<#
.NOTES
    Copyright 1990-2026 Celerium

    NAME: Invoke-DarkWebIDRequest.Tests.ps1
    Type: PowerShell

        AUTHOR:  David Schulte
        DATE:    2026-12-30
        EMAIL:   celerium@Celerium.org

.SYNOPSIS
    Pester tests for the Invoke-DarkWebIDRequest function

.DESCRIPTION
    Pester tests for the Invoke-DarkWebIDRequest function, no request is sent to Dark Web ID

.PARAMETER ModuleName
    The name of the local module to import

    Default value: Celerium.DarkWebID

.PARAMETER Version
    The version of the local module to import

    If the 'buildTarget' is set to 'built' this parameter is also used to find the built module

.PARAMETER BuildTarget
    Which version of the module to run tests against

    Allowed values:
        'built', 'notBuilt'

.EXAMPLE
    Invoke-Pester -Path .\Invoke-DarkWebIDRequest.Tests.ps1

.LINK
    https://celerium.org

#>

#Requires -Version 5.1
#Requires -Modules @{ ModuleName='Pester'; ModuleVersion='6.0.0' }

[CmdletBinding()]
param (
    [Parameter(Mandatory = $false)]
    [ValidateNotNullOrEmpty()]
    [string]$ModuleName = 'Celerium.DarkWebID',

    [Parameter(Mandatory=$true)]
    [ValidateNotNullOrEmpty()]
    [string]$Version,

    [Parameter(Mandatory=$true)]
    [ValidateSet('built','notBuilt')]
    [string]$BuildTarget
)

BeforeDiscovery {
    $PesterTestName = (Get-Item -Path $PSCommandPath).Name
}

BeforeAll {

    $TestsPath = $PSScriptRoot
    while ($TestsPath -and -not (Test-Path -Path (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1'))) { $TestsPath = Split-Path -Path $TestsPath -Parent }
    . (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1')

    Import-TestModule -ModuleName $ModuleName -Version $Version -BuildTarget $BuildTarget
    Add-TestNetworkGuard -ModuleName $ModuleName
    Add-FakeHttpException

    $UserName   = 'user@example.com'
    $Password   = 'secret-password-1234'
    $Token      = [System.Convert]::ToBase64String([System.Text.Encoding]::UTF8.GetBytes("${UserName}:${Password}"))
    $BaseUri    = 'https://api.example.test'

}

AfterAll {
    Remove-TestModule -ModuleName $ModuleName
}

Describe "Testing the [ $BuildTarget ] version of [ $ModuleName ] with [ $PesterTestName ]" {

    BeforeEach {
        Add-DarkWebIDBaseURI -BaseURI $BaseUri
        Add-DarkWebIDAPIKey -UserName $UserName -ApiKey $Password

        Mock Invoke-WebRequest -ModuleName $ModuleName { New-FakeWebResponse }
        Mock Start-Sleep -ModuleName $ModuleName {}
    }

    Context "Invoke-DarkWebIDRequest API requests" {

        It "Sends a GET request with basic authentication" {
            Invoke-DarkWebIDRequest -ResourceURI '/services/v2/organization' | Out-Null

            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter {
                $Method -eq 'GET' -and
                $Uri.OriginalString -ceq 'https://api.example.test/services/v2/organization' -and
                $Headers['Authorization'] -ceq "Basic $Token" -and
                $Headers['Accept'] -eq 'application/json' -and
                $UserAgent -like 'Celerium.DarkWebID/*' -and
                $TimeoutSec -eq 30 -and
                $null -eq $Body
            }
        }

        It "Adds the leading slash of the resource uri" {
            Invoke-DarkWebIDRequest -ResourceURI 'services/user.json' | Out-Null

            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter { $Uri.OriginalString -ceq 'https://api.example.test/services/user.json' }
        }

        It "Returns the JSON response as an object" {
            (Invoke-DarkWebIDRequest -ResourceURI '/services/user.json').ok | Should -BeTrue
        }

        It "Returns the content that is not JSON as a string" {
            Mock Invoke-WebRequest -ModuleName $ModuleName { New-FakeWebResponse -Content 'plain text' }

            Invoke-DarkWebIDRequest -ResourceURI '/services/user.json' | Should -Be 'plain text'
        }

        It "Returns nothing for a response without content" {
            Mock Invoke-WebRequest -ModuleName $ModuleName { New-FakeWebResponse -Content '' -StatusCode 204 }

            $Result = @(Invoke-DarkWebIDRequest -Method DELETE -ResourceURI '/services/v2/user/1')

            $Result.Count | Should -Be 0
        }

        It "Decodes the response as UTF-8" {
            $Name = [string][char]0xE9
            Mock Invoke-WebRequest -ModuleName $ModuleName { New-FakeWebResponse -Content ('{"title":"' + $Name + '"}') }

            (Invoke-DarkWebIDRequest -ResourceURI '/services/user.json').title | Should -Be $Name
        }

        It "Sends a JSON body as UTF-8" {
            $Name = [string][char]0xE9

            Invoke-DarkWebIDRequest -Method POST -ResourceURI '/services/v2/user' -Data ([ordered]@{ first_name = $Name; roles = [int[]]@(0) }) | Out-Null

            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter {
                $Method -eq 'POST' -and
                [System.Text.Encoding]::UTF8.GetString($Body) -ceq ('{"first_name":"' + $Name + '","roles":[0]}') -and
                $ContentType -eq 'application/json; charset=utf-8'
            }
        }

        It "Sends a string body as is" {
            Invoke-DarkWebIDRequest -Method PUT -ResourceURI '/services/compromise/1' -Data '{"record_status":2}' | Out-Null

            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter { [System.Text.Encoding]::UTF8.GetString($Body) -ceq '{"record_status":2}' }
        }

        It "Builds the query string with sorted & encoded parameters" {
            $Filter = @{
                'search_record[]'   = @('a', 'b c')
                search              = 'user@example.com'
                beginDate           = [datetime]::new(2026, 1, 2, 3, 4, 5)
                empty               = $null
                flag                = $true
                limit               = 200
            }

            Invoke-DarkWebIDRequest -ResourceURI '/services/compromise.json' -UriFilter $Filter | Out-Null

            $Expected = 'https://api.example.test/services/compromise.json?beginDate=2026-01-02%2003%3A04%3A05&flag=true&limit=200&search=user%40example.com&search_record%5B%5D=a&search_record%5B%5D=b%20c'
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter { $Uri.OriginalString -ceq $Expected }
        }

        It "Does not add a question mark for an empty filter" {
            Invoke-DarkWebIDRequest -ResourceURI '/services/user.json' -UriFilter @{} | Out-Null

            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter { $Uri.OriginalString -ceq 'https://api.example.test/services/user.json' }
        }

        It "Keeps the password & token out of the debug variable" {
            Invoke-DarkWebIDRequest -Method POST -ResourceURI '/services/v2/user' -Data @{ a = 1 } | Out-Null

            $Debug = Get-Variable -Name 'Invoke_DarkWebIDRequest_Parameters' -Scope Global -ValueOnly
            $Debug.Headers['Authorization'] | Should -Be 'Basic *******'
            $Debug.Body | Should -Be '{"a":1}'

            $Text = ($Debug | ConvertTo-Json -Depth 5)
            $Text | Should -Not -BeLike "*$Password*"
            $Text | Should -Not -BeLike "*$Token*"
        }

        It "Writes nothing secret to the verbose output" {
            $Verbose = Invoke-DarkWebIDRequest -ResourceURI '/services/user.json' -Verbose 4>&1 | Out-String

            $Verbose | Should -Not -BeLike "*$Password*"
            $Verbose | Should -Not -BeLike "*$Token*"
        }

        It "Throws when the base URI is not set" {
            Remove-DarkWebIDBaseURI

            { Invoke-DarkWebIDRequest -ResourceURI '/services/user.json' } | Should -Throw '*Add-DarkWebIDBaseURI*'
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 0 -Exactly
        }

        It "Throws when the user name & password are not set" {
            Remove-DarkWebIDAPIKey

            { Invoke-DarkWebIDRequest -ResourceURI '/services/user.json' } | Should -Throw '*Add-DarkWebIDAPIKey*'
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 0 -Exactly
        }

        It "Only accepts the supported methods" {
            { Invoke-DarkWebIDRequest -Method TRACE -ResourceURI '/services/user.json' } | Should -Throw
        }

    }

    Context "Invoke-DarkWebIDRequest paging" {

        It "Does not page without -AllResults" {
            Mock Invoke-WebRequest -ModuleName $ModuleName { New-FakeWebResponse -Content '{"data":[{"id":1}],"meta":{"current_page":1,"last_page":3}}' }

            @(Invoke-DarkWebIDRequest -ResourceURI '/services/v2/organization').Count | Should -Be 1
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 1 -Exactly
        }

        It "Returns every page of a version 2 list & does not change the filter of the caller" {
            $script:Uris = [System.Collections.Generic.List[string]]::new()
            Mock Invoke-WebRequest -ModuleName $ModuleName {
                $script:Uris.Add($Uri.OriginalString)
                New-FakeWebResponse -Content ('{"data":[{"id":1}],"meta":{"current_page":' + $script:Uris.Count + ',"last_page":3}}')
            }
            $Filter = @{ limit = 2 }

            $Pages = @(Invoke-DarkWebIDRequest -ResourceURI '/services/v2/organization' -UriFilter $Filter -AllResults)

            $Pages.Count | Should -Be 3
            $Pages[2].meta.current_page | Should -Be 3
            $script:Uris | Should -Be @(
                'https://api.example.test/services/v2/organization?limit=2'
                'https://api.example.test/services/v2/organization?limit=2&page=2'
                'https://api.example.test/services/v2/organization?limit=2&page=3'
            )
            $Filter.Count | Should -Be 1
            $Filter.ContainsKey('page') | Should -BeFalse
        }

        It "Starts at the page of the filter" {
            $script:Uris = [System.Collections.Generic.List[string]]::new()
            Mock Invoke-WebRequest -ModuleName $ModuleName {
                $script:Uris.Add($Uri.OriginalString)
                New-FakeWebResponse -Content ('{"data":[{"id":1}],"meta":{"current_page":' + ($script:Uris.Count + 1) + ',"last_page":3}}')
            }

            @(Invoke-DarkWebIDRequest -ResourceURI '/services/v2/organization' -UriFilter @{ page = 2 } -AllResults).Count | Should -Be 2
            $script:Uris[0] | Should -BeLike '*?page=2'
            $script:Uris[1] | Should -BeLike '*?page=3'
        }

        It "Follows the next url of a version 1 list" {
            $script:Uris = [System.Collections.Generic.List[string]]::new()
            Mock Invoke-WebRequest -ModuleName $ModuleName {
                $script:Uris.Add($Uri.OriginalString)
                if ($script:Uris.Count -eq 1)       { New-FakeWebResponse -Content '{"list":[{"a":1}],"next":"https://api.example.test/services/user.json?limit=1&page=1"}' }
                elseif ($script:Uris.Count -eq 2)   { New-FakeWebResponse -Content '{"list":[{"a":2}],"next":"https://api.example.test/services/user.json?page=2&limit=1"}' }
                else                                { New-FakeWebResponse -Content '{"list":[{"a":3}]}' }
            }

            @(Invoke-DarkWebIDRequest -ResourceURI '/services/user.json' -UriFilter @{ limit = 1 } -AllResults).Count | Should -Be 3
            $script:Uris | Should -Be @(
                'https://api.example.test/services/user.json?limit=1'
                'https://api.example.test/services/user.json?limit=1&page=1'
                'https://api.example.test/services/user.json?limit=1&page=2'
            )
        }

        It "Stops when the [ <Name> ]" -ForEach @(
            @{ Name = 'version 1 next url does not move forward'; Content = '{"list":[{"a":1}],"next":"https://api.example.test/x?page=1"}'; Calls = 2 }
            @{ Name = 'version 1 list is empty'; Content = '{"list":[],"next":"https://api.example.test/x?page=1"}'; Calls = 1 }
            @{ Name = 'version 2 server ignores the page'; Content = '{"data":[{"id":1}],"meta":{"current_page":1,"last_page":5}}'; Calls = 2 }
            @{ Name = 'version 2 data is empty'; Content = '{"data":[],"meta":{"current_page":1,"last_page":5}}'; Calls = 1 }
            @{ Name = 'response has no paging'; Content = '{"data":{"id":1}}'; Calls = 1 }
        ) {
            Mock Invoke-WebRequest -ModuleName $ModuleName { New-FakeWebResponse -Content $Content }

            @(Invoke-DarkWebIDRequest -ResourceURI '/x' -AllResults).Count | Should -Be $Calls
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times $Calls -Exactly
        }

        It "Only supports -AllResults with GET" {
            { Invoke-DarkWebIDRequest -Method DELETE -ResourceURI '/services/v2/user/1' -AllResults } | Should -Throw '*AllResults*'
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 0 -Exactly
        }

    }

    Context "Invoke-DarkWebIDRequest error handling" {

        It "Explains a [ <StatusCode> ] response" -ForEach @(
            @{ StatusCode = 401; Pattern = '*[[] 401 ] Unauthorized, verify the user name & password - [[] /services/user.json ]' }
            @{ StatusCode = 403; Pattern = "*[[] 403 ]*Permit access to web services*whitelisted*- [[] /services/user.json ]" }
        ) {
            $Exception = New-FakeHttpError -StatusCode $StatusCode
            Mock Invoke-WebRequest -ModuleName $ModuleName { throw $Exception }

            { Invoke-DarkWebIDRequest -ResourceURI '/services/user.json' -WarningAction SilentlyContinue } | Should -Throw $Pattern
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 1 -Exactly
        }

        It "Returns the message & every error of a JSON body" {
            $ErrorRecord = New-FakeHttpError -StatusCode 422 -Body '{"message":"The given data was invalid.","errors":{"limit":["The limit may not be greater than 200."],"page":["The page must be a number."]}}'
            Mock Invoke-WebRequest -ModuleName $ModuleName { throw $ErrorRecord }

            $Message = try { Invoke-DarkWebIDRequest -ResourceURI '/services/v2/organization' -WarningAction SilentlyContinue } catch { $_.Exception.Message }

            $Message | Should -BeLike '*422*The given data was invalid.*'
            $Message | Should -BeLike '*The limit may not be greater than 200.*'
            $Message | Should -BeLike '*The page must be a number.*'
            $Message | Should -BeLike '*- [[] /services/v2/organization ]'
        }

        It "Adds the message of the API to a 403 response" {
            $ErrorRecord = New-FakeHttpError -StatusCode 403 -Body '{"message":"This action is unauthorized."}'
            Mock Invoke-WebRequest -ModuleName $ModuleName { throw $ErrorRecord }

            $Message = try { Invoke-DarkWebIDRequest -ResourceURI '/x' -WarningAction SilentlyContinue } catch { $_.Exception.Message }

            $Message | Should -BeLike '*[[] 403 ]*Permit access to web services*This action is unauthorized. - [[] /x ]'
        }

        It "Does not repeat an error that is also the message" {
            $ErrorRecord = New-FakeHttpError -StatusCode 422 -Body '{"message":"The limit may not be greater than 200.","errors":{"limit":["The limit may not be greater than 200."]}}'
            Mock Invoke-WebRequest -ModuleName $ModuleName { throw $ErrorRecord }

            $Message = try { Invoke-DarkWebIDRequest -ResourceURI '/x' -WarningAction SilentlyContinue } catch { $_.Exception.Message }

            $Message | Should -BeExactly 'Invoke-DarkWebIDRequest : [ 422 ] The limit may not be greater than 200. - [ /x ]'
        }

        It "Reads the response stream when there are no error details" {
            $Exception = [FakeHttpException]::new('The remote server returned an error')
            $Response = [PSCustomObject]@{ StatusCode = 404; Headers = @{} }
            $Response | Add-Member -MemberType ScriptMethod -Name GetResponseStream -Value { [System.IO.MemoryStream]::new([System.Text.Encoding]::UTF8.GetBytes('{"message":"Resource not found."}')) }
            $Exception.Response = $Response
            Mock Invoke-WebRequest -ModuleName $ModuleName { throw $Exception }

            { Invoke-DarkWebIDRequest -ResourceURI '/x' -WarningAction SilentlyContinue } | Should -Throw '*404*Resource not found.*'
        }

        It "Uses the exception message for a body that is not JSON" {
            $ErrorRecord = New-FakeHttpError -StatusCode 500 -Message 'Internal Server Error' -Body '<html>500</html>'
            Mock Invoke-WebRequest -ModuleName $ModuleName { throw $ErrorRecord }

            { Invoke-DarkWebIDRequest -ResourceURI '/x' -WarningAction SilentlyContinue } | Should -Throw '*500*Internal Server Error - [[] /x ]'
        }

        It "Never returns the password or token in an error" {
            $ErrorRecord = New-FakeHttpError -StatusCode 400 -Body ('{"message":"bad ' + $Password + ' Basic ' + $Token + '"}')
            Mock Invoke-WebRequest -ModuleName $ModuleName { throw $ErrorRecord }

            $Message = try { Invoke-DarkWebIDRequest -ResourceURI '/x' -WarningAction SilentlyContinue } catch { $_.Exception.Message }

            $Message | Should -BeLike '*400*bad*'
            $Message | Should -Not -BeLike "*$Password*"
            $Message | Should -Not -BeLike "*$Token*"
        }

        It "Retries a [ <StatusCode> ] response of a GET request" -ForEach @(
            @{ StatusCode = 429 }
            @{ StatusCode = 502 }
            @{ StatusCode = 503 }
            @{ StatusCode = 504 }
        ) {
            $Exception = New-FakeHttpError -StatusCode $StatusCode
            $script:Calls = 0
            Mock Invoke-WebRequest -ModuleName $ModuleName {
                $script:Calls++
                if ($script:Calls -lt 3) { throw $Exception }
                New-FakeWebResponse
            }

            (Invoke-DarkWebIDRequest -ResourceURI '/x' -WarningAction SilentlyContinue).ok | Should -BeTrue
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 3 -Exactly
            Should -Invoke Start-Sleep -ModuleName $ModuleName -Times 2 -Exactly
        }

        It "Does not retry the lockout after failed logins" {
            $ErrorRecord = New-FakeHttpError -StatusCode 429 -Body '{"message":"Too many failed login attempts. Please try again in 5 hours 59 minutes or reset your password."}'
            Mock Invoke-WebRequest -ModuleName $ModuleName { throw $ErrorRecord }

            { Invoke-DarkWebIDRequest -ResourceURI '/x' -WarningAction SilentlyContinue } | Should -Throw '*429*Too many failed login attempts*'
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 1 -Exactly
            Should -Invoke Start-Sleep -ModuleName $ModuleName -Times 0 -Exactly
        }

        It "Retries a GET request without a response" {
            Mock Invoke-WebRequest -ModuleName $ModuleName { throw [System.InvalidOperationException]::new('No such host') }

            { Invoke-DarkWebIDRequest -ResourceURI '/x' -WarningAction SilentlyContinue } | Should -Throw '*Maximum retry attempts*No such host*'
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 3 -Exactly
        }

        It "Waits as long as the Retry-After header defines, at most 120 seconds" {
            $Exception = New-FakeHttpError -StatusCode 429 -Headers @{ 'Retry-After' = '600' }
            Mock Invoke-WebRequest -ModuleName $ModuleName { throw $Exception }

            { Invoke-DarkWebIDRequest -ResourceURI '/x' -WarningAction SilentlyContinue } | Should -Throw '*Maximum retry attempts*429*600*'
            Should -Invoke Start-Sleep -ModuleName $ModuleName -Times 2 -Exactly -ParameterFilter { $Seconds -eq 120 }
        }

        It "Does not retry a [ <StatusCode> ] response" -ForEach @(
            @{ StatusCode = 400 }
            @{ StatusCode = 404 }
            @{ StatusCode = 500 }
        ) {
            $Exception = New-FakeHttpError -StatusCode $StatusCode
            Mock Invoke-WebRequest -ModuleName $ModuleName { throw $Exception }

            { Invoke-DarkWebIDRequest -ResourceURI '/x' -WarningAction SilentlyContinue } | Should -Throw "*$StatusCode*"
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 1 -Exactly
        }

        It "Never retries a [ <Method> ] request" -ForEach @(
            @{ Method = 'POST' }
            @{ Method = 'PUT' }
            @{ Method = 'PATCH' }
            @{ Method = 'DELETE' }
        ) {
            $Exception = New-FakeHttpError -StatusCode 503
            Mock Invoke-WebRequest -ModuleName $ModuleName { throw $Exception }

            { Invoke-DarkWebIDRequest -Method $Method -ResourceURI '/x' -WarningAction SilentlyContinue } | Should -Throw
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 1 -Exactly
            Should -Invoke Start-Sleep -ModuleName $ModuleName -Times 0 -Exactly
        }

    }

}
