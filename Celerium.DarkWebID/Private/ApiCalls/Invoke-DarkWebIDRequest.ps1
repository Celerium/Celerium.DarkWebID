function Invoke-DarkWebIDRequest {
<#
    .SYNOPSIS
        Makes an API request to Dark Web ID

    .DESCRIPTION
        The Invoke-DarkWebIDRequest cmdlet invokes an API request to the Dark Web ID REST API

        This is an internal function that is used by all public functions

        API requests are authenticated with HTTP Basic authentication that is built from the
        user name & password defined by Add-DarkWebIDAPIKey. The Authorization header is never
        written to the verbose output, error messages, or the debug variable

        GET requests are read-only & are retried (at most 3 attempts) when there is no response or
        the server answers with 429, 502, 503, or 504. Any other request is a write request and is never retried

        Dark Web ID answers with 429 for several hours after too many failed logins of a user, such a
        response is not retried because every attempt is another failed login

        A response without content (such as 204 No Content) returns nothing

    .PARAMETER Method
        Defines the type of API method to use

        Allowed values:
        'GET', 'POST', 'PUT', 'PATCH', 'DELETE'

    .PARAMETER ResourceURI
        Defines the resource uri (url) path to use when creating the API call

        The path is appended to the base URI defined by Add-DarkWebIDBaseURI

    .PARAMETER UriFilter
        Defines the query string parameters of the request as a hashtable

        An array value repeats the parameter name, a null value is skipped, a boolean is sent in
        lower case, & a date is sent as 'yyyy-MM-dd HH:mm:ss'

    .PARAMETER Data
        Optional object to send as the JSON request body

        A string is sent as is and must already be JSON, any other object is converted to JSON

    .PARAMETER AllResults
        Requests every page of a list endpoint & returns every page response as a separate object

        Only supported with the GET method

    .PARAMETER TimeoutSec
        Defines how many seconds to wait for a response before the request fails

        Default value: 30

    .EXAMPLE
        Invoke-DarkWebIDRequest -ResourceURI '/services/v2/organization'

        Returns the first page of organizations of the user that is defined by Add-DarkWebIDAPIKey

    .EXAMPLE
        Invoke-DarkWebIDRequest -ResourceURI '/services/compromise.json' -UriFilter @{ limit = 200 } -AllResults

        Returns every page of compromises

    .EXAMPLE
        Invoke-DarkWebIDRequest -Method PATCH -ResourceURI '/services/v2/user/123' -Data @{ status = $false }

        Disables the user with the ID 123

    .NOTES
        N/A

    .LINK
        https://celerium.github.io/Celerium.DarkWebID/site/Internal/Invoke-DarkWebIDRequest.html
#>

    [CmdletBinding()]
    [Alias('Invoke-DWIRequest')]
    param (
        [Parameter()]
        [ValidateSet('GET', 'POST', 'PUT', 'PATCH', 'DELETE')]
        [string]$Method = 'GET',

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$ResourceURI,

        [Parameter()]
        [hashtable]$UriFilter,

        [Parameter()]
        $Data,

        [Parameter()]
        [switch]$AllResults,

        [Parameter()]
        [ValidateRange(1, 600)]
        [int]$TimeoutSec = 30
    )

    begin {

        $FunctionName   = $MyInvocation.MyCommand.Name
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

        $IsWrite        = $Method -ne 'GET'

        if ($AllResults -and $IsWrite) {
            throw "Invoke-DarkWebIDRequest : AllResults is only supported with the GET method, not [ $Method ] - [ $ResourceURI ]"
        }

        # The progress bar makes Invoke-WebRequest much slower in Windows PowerShell
        $ProgressPreference = 'SilentlyContinue'

        # Windows PowerShell does not always negotiate TLS 1.2 by default
        if ($PSEdition -eq 'Desktop') {
            [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
        }

        $BaseURI = Get-DarkWebIDBaseURI -WarningAction SilentlyContinue
        if (-not $BaseURI) {
            throw "No base uri found, please run Add-DarkWebIDBaseURI to continue"
        }

        $UserName   = Get-DarkWebIDAPIKey -UserName -WarningAction SilentlyContinue
        $ApiKey     = Get-DarkWebIDAPIKey -AsPlainText -WarningAction SilentlyContinue
        if (-not $UserName -or -not $ApiKey) {
            throw "No user name & password found, please run Add-DarkWebIDAPIKey to continue"
        }

        $Token          = [System.Convert]::ToBase64String([System.Text.Encoding]::UTF8.GetBytes("${UserName}:${ApiKey}"))
        $RequestHeaders = @{ 'Accept' = 'application/json'; 'Authorization' = "Basic $Token" }

        $TargetUri  = $BaseURI + '/' + $ResourceURI.TrimStart('/')
        $Target     = $ResourceURI

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $Method ] request of [ $Target ]"

        # A copy, paging must not change the hashtable of the caller
        $QueryFilter = @{}
        if ($UriFilter) {
            foreach ($Key in $UriFilter.Keys) { $QueryFilter[$Key] = $UriFilter[$Key] }
        }

        do {

            $NextPage = $null

            $Keys = [string[]]@($QueryFilter.Keys)
            [System.Array]::Sort($Keys, [System.StringComparer]::Ordinal)

            $Query = @(
                foreach ($Key in $Keys) {
                    foreach ($Value in @($QueryFilter[$Key])) {

                        if ($null -eq $Value) { continue }

                        $Text = if ($Value -is [bool]) { "$Value".ToLowerInvariant() }
                                elseif ($Value -is [datetime]) { $Value.ToString('yyyy-MM-dd HH:mm:ss', [System.Globalization.CultureInfo]::InvariantCulture) }
                                else { [string]::Format([System.Globalization.CultureInfo]::InvariantCulture, '{0}', $Value) }

                        [System.Uri]::EscapeDataString($Key) + '=' + [System.Uri]::EscapeDataString($Text)

                    }
                }
            )

            $InvokeParams = @{
                Method          = $Method
                Uri             = if ($Query.Count -gt 0) { $TargetUri + '?' + ($Query -join '&') } else { $TargetUri }
                Headers         = $RequestHeaders
                UserAgent       = $DarkWebIDModuleUserAgent
                TimeoutSec      = $TimeoutSec
                UseBasicParsing = $true
                ErrorAction     = 'Stop'
            }

            # Keeps the password & token out of the debug variable
            $DebugParams = @{} + $InvokeParams
            $DebugParams.Headers = @{} + $RequestHeaders
            $DebugParams.Headers['Authorization'] = 'Basic *******'

            if ($PSBoundParameters.ContainsKey('Data')) {
                $Json = if ($Data -is [string]) { $Data } else { ConvertTo-Json -InputObject $Data -Depth 10 -Compress }

                # Sent as bytes so that both PowerShell editions use UTF-8
                $InvokeParams.Body          = [System.Text.Encoding]::UTF8.GetBytes($Json)
                $InvokeParams.ContentType   = 'application/json; charset=utf-8'

                $DebugParams.Body           = $Json
                $DebugParams.ContentType    = $InvokeParams.ContentType
            }

            Set-Variable -Name $ParameterName -Value $DebugParams -Scope Global -Force -Confirm:$false -WhatIf:$false

            $RetryCount = 0
            $RetryMax   = 3
            $Response   = $null

            while ($true) {

                try {

                    $WebResponse = Invoke-WebRequest @InvokeParams

                    # Windows PowerShell decodes responses without a charset as ISO-8859-1
                    $Content = if ($WebResponse.RawContentStream) { [System.Text.Encoding]::UTF8.GetString($WebResponse.RawContentStream.ToArray()) } else { '' }

                    if ($Content.TrimStart() -match '^[\{\[]')  { $Response = $Content | ConvertFrom-Json }
                    elseif ($Content.Trim())                    { $Response = $Content }

                    break

                }
                catch {

                    $ErrorRecord    = $_
                    $StatusCode     = $null
                    $RetryAfter     = $null
                    $ErrorBody      = "$($ErrorRecord.ErrorDetails.Message)".Trim()

                    if ($ErrorRecord.Exception.Response) {

                        $StatusCode = [int]$ErrorRecord.Exception.Response.StatusCode

                        try {
                            $ResponseHeaders = $ErrorRecord.Exception.Response.Headers
                            if ($ResponseHeaders.GetType().Name -eq 'HttpResponseHeaders') {
                                if ($ResponseHeaders.RetryAfter.Delta) { $RetryAfter = [int]$ResponseHeaders.RetryAfter.Delta.TotalSeconds }
                            }
                            elseif ($ResponseHeaders['Retry-After']) { $RetryAfter = [int]$ResponseHeaders['Retry-After'] }
                        }
                        catch { Write-Verbose "[ $FunctionName ] - Unable to read the Retry-After header" }

                        # Windows PowerShell does not always add the response body to the ErrorDetails
                        if (-not $ErrorBody -and $ErrorRecord.Exception.Response.PSObject.Methods['GetResponseStream']) {
                            try {
                                $Stream = $ErrorRecord.Exception.Response.GetResponseStream()
                                if ($Stream.CanSeek) { $Stream.Position = 0 }
                                $ErrorBody = [System.IO.StreamReader]::new($Stream, [System.Text.Encoding]::UTF8).ReadToEnd().Trim()
                            }
                            catch { Write-Verbose "[ $FunctionName ] - Unable to read the response body" }
                        }

                    }

                    $Detail = $ErrorRecord.Exception.Message
                    $ApiMessage = ''
                    if ($ErrorBody.StartsWith('{')) {
                        try {
                            $ErrorObject    = $ErrorBody | ConvertFrom-Json
                            $Messages       = @( @($ErrorObject.message) + @($ErrorObject.errors.PSObject.Properties | ForEach-Object { $_.Value }) | Where-Object { $_ } | Select-Object -Unique )
                            if ($Messages.Count -gt 0) { $Detail = $Messages -join ' '; $ApiMessage = " - $Detail" }
                        }
                        catch { Write-Verbose "[ $FunctionName ] - The response body is not valid JSON" }
                    }

                    # The server could repeat what was sent, the credentials never become part of a message
                    $Detail = $Detail.Replace($Token, '*******').Replace($ApiKey, '*******')
                    $ApiMessage = $ApiMessage.Replace($Token, '*******').Replace($ApiKey, '*******')

                    $Code       = if ($StatusCode) { "[ $StatusCode ] " } else { '' }
                    $Message    = switch ($StatusCode) {
                                    401     { "[ 401 ] Unauthorized, verify the user name & password" }
                                    403     { "[ 403 ] Access denied, verify the user name & password, that 'Permit access to web services' is enabled for the user, that this IP address is whitelisted, & that the user has access to the resource$ApiMessage" }
                                    429     { "[ 429 ] The rate limit was reached$(if ($RetryAfter) { ", wait [ $RetryAfter ] seconds" }) - $Detail" }
                                    default { "$Code$Detail" }
                                }

                    # A write request is never sent again because it could be applied twice, a lockout after failed logins lasts for hours
                    $LockedOut  = $StatusCode -eq 429 -and $Detail -match 'failed login'
                    $Retryable  = (-not $IsWrite) -and (-not $LockedOut) -and ( ($null -eq $StatusCode) -or ($StatusCode -in 429, 502, 503, 504) )

                    if (-not $Retryable) {
                        Write-Warning "The [ $ParameterName ] variable can provide extra details"
                        throw "Invoke-DarkWebIDRequest : $Message - [ $Target ]"
                    }

                    $RetryCount++
                    if ($RetryCount -ge $RetryMax) {
                        throw "Invoke-DarkWebIDRequest : Maximum retry attempts reached [ $RetryCount/$RetryMax ] - $Message - [ $Target ]"
                    }

                    $WaitTime = [Math]::Min( [Math]::Pow(2, $RetryCount) + (Get-Random -Minimum 0 -Maximum 5), 60 )
                    if ($RetryAfter) { $WaitTime = [Math]::Min($RetryAfter, 120) }

                    Write-Warning "Invoke-DarkWebIDRequest : ${Code}Retrying request [ $Target ] in [ $WaitTime ] seconds - Attempt [ $RetryCount/$RetryMax ]"
                    Start-Sleep -Seconds $WaitTime

                }

            }

            if ($null -ne $Response) { $Response }

            if ($AllResults) {

                # v2 responses have meta.current_page & meta.last_page, v1 responses have a next url
                if ($Response.meta) {
                    if ($Response.data -and [int]$Response.meta.current_page -lt [int]$Response.meta.last_page) {
                        $NextPage = [int]$Response.meta.current_page + 1
                    }
                }
                elseif ($Response.list -and "$($Response.next)" -match '[?&]page=(?<Page>\d+)') {
                    $NextPage = [int]$Matches.Page
                }

                # Only ever moves forward so that a server that ignores the page can not cause a loop
                if ($null -ne $NextPage -and $NextPage -le [int]$QueryFilter['page']) { $NextPage = $null }
                if ($null -ne $NextPage) { $QueryFilter['page'] = $NextPage }

            }

        } while ($null -ne $NextPage)

    }

    end {}

}
