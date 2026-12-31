function Test-DarkWebIDAPIKey {
<#
    .SYNOPSIS
        Test the Dark Web ID user name & password

    .DESCRIPTION
        The Test-DarkWebIDAPIKey cmdlet tests the base URI & credentials that
        are defined by the Add-DarkWebIDBaseURI & Add-DarkWebIDAPIKey cmdlets

        Helpful when needing to validate general functionality or when using
        RMM deployment tools

        The test makes a single GET request to the /services/v2/organization endpoint

        A StatusCode of 0 means that no response was received from the server

    .PARAMETER BaseURI
        Define the base URI for the Dark Web ID API connection

        By default the value used is the one defined by the
        Add-DarkWebIDBaseURI function

    .EXAMPLE
        Test-DarkWebIDAPIKey

        Tests the base URI & credentials that are defined by the
        Add-DarkWebIDBaseURI & Add-DarkWebIDAPIKey cmdlets

    .EXAMPLE
        Test-DarkWebIDAPIKey -BaseURI https://secure.darkwebid.com

        Tests the credentials that were defined by the Add-DarkWebIDAPIKey cmdlet

        The full test uri in this example is:
            https://secure.darkwebid.com/services/v2/organization?limit=1

    .NOTES
        N/A

    .LINK
        https://celerium.github.io/Celerium.DarkWebID/site/Internal/Test-DarkWebIDAPIKey.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Test')]
    [Alias('Test-DWIAPIKey')]
    Param (
        [parameter(Mandatory = $false)]
        [ValidateNotNullOrEmpty()]
        [string]$BaseURI = $DarkWebIDModuleBaseUri
    )

    begin {}

    process {

        if ([bool]$BaseURI -eq $false) {
            Write-Error "The base URI is not set. Please run the Add-DarkWebIDBaseURI cmdlet before running this function"
            return
        }

        $UserName   = Get-DarkWebIDAPIKey -UserName -WarningAction SilentlyContinue
        $ApiKey     = Get-DarkWebIDAPIKey -AsPlainText -WarningAction SilentlyContinue

        if (-not $UserName -or -not $ApiKey) {
            Write-Error "The user name & password are not set. Please run the Add-DarkWebIDAPIKey cmdlet before running this function"
            return
        }

        # Windows PowerShell does not always negotiate TLS 1.2 by default
        if ($PSEdition -eq 'Desktop') {
            [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
        }

        $TargetUri  = $BaseURI.TrimEnd('/') + '/services/v2/organization?limit=1'
        $Token      = [System.Convert]::ToBase64String([System.Text.Encoding]::UTF8.GetBytes("${UserName}:${ApiKey}"))
        Write-Verbose "Testing credentials against [ $TargetUri ]"

        try {

            $Parameters = @{
                'Method'            = 'GET'
                'Uri'               = $TargetUri
                'Headers'           = @{ 'Accept' = 'application/json'; 'Authorization' = "Basic $Token" }
                'UserAgent'         = $DarkWebIDModuleUserAgent
                'UseBasicParsing'   = $true
                'TimeoutSec'        = 30
            }

            $RestOutput = Invoke-WebRequest @Parameters -ErrorAction Stop

        }
        catch {

            # Windows PowerShell exposes StatusDescription, PowerShell Core exposes ReasonPhrase
            $Description = if ($PSEdition -eq 'Desktop') { $_.Exception.Response.StatusDescription } else { $_.Exception.Response.ReasonPhrase }

            [PSCustomObject]@{
                Method              = 'GET'
                StatusCode          = [int]$_.Exception.Response.StatusCode
                StatusDescription   = $Description
                Message             = $_.Exception.Message.Replace($Token, '*******').Replace($ApiKey, '*******')
                URI                 = $TargetUri
            }

        }
        finally {
            $Parameters = $null
        }

        if ($RestOutput) {

            [PSCustomObject]@{
                StatusCode          = [int]$RestOutput.StatusCode
                StatusDescription   = $RestOutput.StatusDescription
                URI                 = $TargetUri
            }

        }

    }

    end {}

}
