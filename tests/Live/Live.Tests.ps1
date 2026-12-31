<#
.NOTES
    Copyright 1990-2026 Celerium

    NAME: Live.Tests.ps1
    Type: PowerShell

        AUTHOR:  David Schulte
        DATE:    2026-12-30
        EMAIL:   celerium@Celerium.org

.SYNOPSIS
    Live read-only Pester tests against the Dark Web ID API

.DESCRIPTION
    Makes real, read-only (GET) requests to the Dark Web ID API

    The tests are tagged 'Live' & are excluded by Invoke-PesterTests.ps1 unless -IncludeTag Live is used

    The "Unauthenticated" checks only verify that the API is reachable & that a call with credentials
    that are not valid fails, they use a new made-up user name on every run because Dark Web ID locks
    a user name for several hours after a few failed logins

    The other tests are skipped unless the following environment variables are set:
        DarkWebID_USER_NAME   - Required, the Dark Web ID user name
        DarkWebID_API_KEY     - Required, the Dark Web ID specific password of the user
        DarkWebID_BASE_URI    - Optional, defaults to https://secure.darkwebid.com

    Results can contain leaked passwords & customer data, the tests only compare counts, property
    names, & types so that returned values are never written to the output

    The live search endpoint is not called & nothing is created, changed, or deleted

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
    .\build\Invoke-PesterTests.ps1 -Version 1.0.0 -IncludeTag Live -ExcludeTag Online

    Runs only the live tests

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
    $LiveConfigured = [bool]($env:DarkWebID_USER_NAME -and $env:DarkWebID_API_KEY)
}

BeforeAll {

    $TestsPath = $PSScriptRoot
    while ($TestsPath -and -not (Test-Path -Path (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1'))) { $TestsPath = Split-Path -Path $TestsPath -Parent }
    . (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1')

    Import-TestModule -ModuleName $ModuleName -Version $Version -BuildTarget $BuildTarget -KeepEnvironment

}

AfterAll {
    Remove-TestModule -ModuleName $ModuleName
}

Describe "Testing the live read-only functions of [ $ModuleName ] with [ $PesterTestName ]" -Tag @('Live') {

    BeforeEach {
        # Spaces the calls to keep the load on the API low
        Start-Sleep -Milliseconds 500
    }

    Context "Unauthenticated" {

        BeforeAll {
            # Credentials from the environment are kept aside & restored after the checks
            $SavedUserName  = Get-DarkWebIDAPIKey -UserName -WarningAction SilentlyContinue
            $SavedApiKey    = Get-DarkWebIDAPIKey -WarningAction SilentlyContinue
            $SavedBaseUri   = Get-DarkWebIDBaseURI -WarningAction SilentlyContinue

            Add-DarkWebIDBaseURI
            Add-DarkWebIDAPIKey -UserName "nobody-$([guid]::NewGuid().ToString('N'))@example.com" -ApiKey 'not-a-real-password'
        }

        AfterAll {
            Remove-DarkWebIDAPIKey -WarningAction SilentlyContinue
            if ($SavedUserName -and $SavedApiKey) { Add-DarkWebIDAPIKey -UserName $SavedUserName -ApiKeySecureString $SavedApiKey }
            if ($SavedBaseUri) { Add-DarkWebIDBaseURI -BaseURI $SavedBaseUri }
        }

        It "Test-DarkWebIDAPIKey reports credentials that are not valid" {
            $Result = Test-DarkWebIDAPIKey

            $Result.StatusCode | Should -BeIn @(401, 403)
            $Result.URI | Should -Be 'https://secure.darkwebid.com/services/v2/organization?limit=1'
        }

        It "A version 2 function throws for credentials that are not valid" {
            { Get-DarkWebIDOrganization -Limit 1 -WarningAction SilentlyContinue } | Should -Throw '*Invoke-DarkWebIDRequest : [[] 40[13] ]*'
        }

        It "A version 1 function throws for credentials that are not valid" {
            { Get-DarkWebIDUser -Limit 1 -WarningAction SilentlyContinue } | Should -Throw '*Invoke-DarkWebIDRequest : [[] 40[13] ]*'
        }

    }

    Context "Authentication" -Skip:(-not $LiveConfigured) {

        It "The user name & password are valid" {
            (Test-DarkWebIDAPIKey).StatusCode | Should -Be 200
        }

    }

    Context "Version 1 lists" -Skip:(-not $LiveConfigured) {

        It "[ <Function> ] returns at most one item with -Limit 1" -ForEach @(
            @{ Function = 'Get-DarkWebIDOrganizationSummary'; Parameter = 'OrganizationUuid' }
            @{ Function = 'Get-DarkWebIDSupplyChain'; Parameter = 'SupplyChainUuid' }
            @{ Function = 'Get-DarkWebIDCompromise'; Parameter = 'CompromiseUuid' }
            @{ Function = 'Get-DarkWebIDUser'; Parameter = 'UserUuid' }
        ) {
            $Items = @(& $Function -Limit 1)
            Start-Sleep -Milliseconds 500
            $Page = @(& $Function -Limit 1 -Raw)

            $Items.Count | Should -BeLessOrEqual 1
            $Page.Count | Should -Be 1
            ($Page[0].PSObject.Properties.Name -contains 'list') | Should -BeTrue

            if ($Items.Count -eq 0 -or -not $Items[0].uuid) { return }

            Start-Sleep -Milliseconds 500
            $Parameters = @{ $Parameter = $Items[0].uuid }
            @(& $Function @Parameters).Count | Should -Be 1
        }

        It "Adds the UTC dates to a compromise" {
            $Items = @(Get-DarkWebIDCompromise -Limit 1)

            if ($Items.Count -eq 0) { Set-ItResult -Skipped -Because "there are no compromises"; return }

            $Items[0].OccurredUtc -is [datetime] | Should -BeTrue
            $Items[0].DetectedUtc -is [datetime] | Should -BeTrue
        }

        It "Requests the next page with -AllResults" {
            $Pages = @(Get-DarkWebIDCompromise -AllResults -Limit 1 -Raw | Select-Object -First 2)

            if (-not $Pages[0].next) { Set-ItResult -Skipped -Because "there is only one page"; return }

            $Pages.Count | Should -Be 2
        }

    }

    Context "Version 2" -Skip:(-not $LiveConfigured) {

        BeforeAll {
            $Organization = @(Get-DarkWebIDOrganization -Limit 1)
        }

        It "Gets one organization with -Limit 1" {
            $Organization.Count | Should -BeLessOrEqual 1
            if ($Organization.Count -eq 1) { [bool]$Organization[0].id | Should -BeTrue }
        }

        It "Requests the next page with -AllResults" {
            $Pages = @(Get-DarkWebIDOrganization -AllResults -Limit 1 -Raw | Select-Object -First 2)

            if ($Pages[0].meta.last_page -lt 2) { Set-ItResult -Skipped -Because "there is only one page"; return }

            $Pages.Count | Should -Be 2
            $Pages[1].meta.current_page | Should -Be 2
        }

        It "[ <Function> ] accepts an organization from the pipeline" -ForEach @(
            @{ Function = 'Get-DarkWebIDOrganizationNotification' }
            @{ Function = 'Get-DarkWebIDOrganizationReportingPreference' }
            @{ Function = 'Get-DarkWebIDReporting' }
        ) {
            if ($Organization.Count -eq 0) { Set-ItResult -Skipped -Because "there are no organizations"; return }

            try { $Result = @($Organization[0] | & $Function -WarningAction SilentlyContinue) }
            catch {
                if ($_.Exception.Message -like '*`[ 404 `]*') { Set-ItResult -Skipped -Because "nothing is configured for the organization"; return }
                throw
            }

            $Result.Count | Should -Be 1
        }

        It "[ <Function> ] returns at most one item with -Limit 1" -ForEach @(
            @{ Function = 'Get-DarkWebIDOrganizationUser' }
            @{ Function = 'Get-DarkWebIDMonitorDomain' }
        ) {
            if ($Organization.Count -eq 0) { Set-ItResult -Skipped -Because "there are no organizations"; return }

            @($Organization[0] | & $Function -Limit 1).Count | Should -BeLessOrEqual 1
        }

        It "Gets the preferences of a user" {
            if ($Organization.Count -eq 0) { Set-ItResult -Skipped -Because "there are no organizations"; return }

            $User = @(Get-DarkWebIDOrganization -Limit 5 | Get-DarkWebIDOrganizationUser -Limit 1 | Select-Object -First 1)
            if ($User.Count -eq 0) { Set-ItResult -Skipped -Because "the organization has no users"; return }

            @($User[0] | Get-DarkWebIDUserPreference).Count | Should -Be 1
        }

    }

}
