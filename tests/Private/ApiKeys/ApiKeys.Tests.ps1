<#
.NOTES
    Copyright 1990-2026 Celerium

    NAME: ApiKeys.Tests.ps1
    Type: PowerShell

        AUTHOR:  David Schulte
        DATE:    2026-12-30
        EMAIL:   celerium@Celerium.org

.SYNOPSIS
    Pester tests for the Dark Web ID user name & password functions

.DESCRIPTION
    Pester tests for Add-DarkWebIDAPIKey, Get-DarkWebIDAPIKey, Remove-DarkWebIDAPIKey,
    & Test-DarkWebIDAPIKey, no request is sent to Dark Web ID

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
    Invoke-Pester -Path .\ApiKeys.Tests.ps1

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

}

AfterAll {
    Remove-TestModule -ModuleName $ModuleName
}

Describe "Testing the [ $BuildTarget ] version of [ $ModuleName ] with [ $PesterTestName ]" {

    Context "Add-DarkWebIDAPIKey" {

        BeforeEach {
            Remove-Variable -Name 'DarkWebIDModuleApiSecretKey', 'DarkWebIDModuleUserName' -Scope Global -Force -ErrorAction SilentlyContinue
        }

        It "Stores the user name & the password as a SecureString" {
            Add-DarkWebIDAPIKey -UserName $UserName -ApiKey $Password

            $DarkWebIDModuleUserName | Should -Be $UserName
            $DarkWebIDModuleApiSecretKey | Should -BeOfType [securestring]
            Get-DarkWebIDAPIKey -AsPlainText | Should -Be $Password
        }

        It "Accepts the password from the pipeline" {
            $Password | Add-DarkWebIDAPIKey -UserName $UserName

            Get-DarkWebIDAPIKey -AsPlainText | Should -Be $Password
        }

        It "Accepts the [ Password ] alias of the parameter" {
            Add-DarkWebIDAPIKey -UserName $UserName -Password $Password

            Get-DarkWebIDAPIKey -AsPlainText | Should -Be $Password
        }

        It "Accepts a SecureString" {
            Add-DarkWebIDAPIKey -UserName $UserName -ApiKeySecureString (ConvertTo-SecureString $Password -AsPlainText -Force)

            Get-DarkWebIDAPIKey -AsPlainText | Should -Be $Password
        }

        It "Prompts for the password when there is none" {
            Mock Read-Host -ModuleName $ModuleName { ConvertTo-SecureString 'typed-password' -AsPlainText -Force }

            Add-DarkWebIDAPIKey -UserName $UserName

            Get-DarkWebIDAPIKey -AsPlainText | Should -Be 'typed-password'
            Should -Invoke Read-Host -ModuleName $ModuleName -Times 1 -Exactly
        }

        It "Replaces a stored user name & password" {
            Add-DarkWebIDAPIKey -UserName $UserName -ApiKey $Password
            Add-DarkWebIDAPIKey -UserName 'other@example.com' -ApiKey 'other'

            Get-DarkWebIDAPIKey -UserName | Should -Be 'other@example.com'
            Get-DarkWebIDAPIKey -AsPlainText | Should -Be 'other'
        }

        It "Does not accept the user name [ <Value> ]" -ForEach @(
            @{ Value = '' }
            @{ Value = 'user:name' }
        ) {
            { Add-DarkWebIDAPIKey -UserName $Value -ApiKey $Password } | Should -Throw
        }

        It "Has the alias [ <Alias> ]" -ForEach @(
            @{ Alias = 'Set-DarkWebIDAPIKey' }
            @{ Alias = 'Add-DWIAPIKey' }
            @{ Alias = 'Set-DWIAPIKey' }
        ) {
            (Get-Alias -Name $Alias).ResolvedCommand.Name | Should -Be 'Add-DarkWebIDAPIKey'
        }

    }

    Context "Get-DarkWebIDAPIKey" {

        It "Returns the password as a SecureString by default" {
            Add-DarkWebIDAPIKey -UserName $UserName -ApiKey $Password

            Get-DarkWebIDAPIKey | Should -BeOfType [securestring]
        }

        It "Returns the user name" {
            Add-DarkWebIDAPIKey -UserName $UserName -ApiKey $Password

            Get-DarkWebIDAPIKey -UserName | Should -Be $UserName
        }

        It "Warns when the password is not set" {
            Remove-DarkWebIDAPIKey -WarningAction SilentlyContinue

            Get-DarkWebIDAPIKey -WarningVariable Warning -WarningAction SilentlyContinue | Should -BeNullOrEmpty
            $Warning | Should -Not -BeNullOrEmpty
        }

    }

    Context "Remove-DarkWebIDAPIKey" {

        It "Removes the user name & the password" {
            Add-DarkWebIDAPIKey -UserName $UserName -ApiKey $Password

            Remove-DarkWebIDAPIKey

            Get-Variable -Name 'DarkWebIDModuleApiSecretKey' -Scope Global -ErrorAction SilentlyContinue | Should -BeNullOrEmpty
            Get-Variable -Name 'DarkWebIDModuleUserName' -Scope Global -ErrorAction SilentlyContinue | Should -BeNullOrEmpty
        }

        It "Does not remove anything with -WhatIf" {
            Add-DarkWebIDAPIKey -UserName $UserName -ApiKey $Password

            Remove-DarkWebIDAPIKey -WhatIf

            Get-DarkWebIDAPIKey -UserName | Should -Be $UserName
        }

        It "Warns when there is nothing to remove" {
            Remove-DarkWebIDAPIKey -WarningAction SilentlyContinue
            Remove-DarkWebIDAPIKey -WarningVariable Warning -WarningAction SilentlyContinue

            $Warning | Should -Not -BeNullOrEmpty
        }

    }

    Context "Test-DarkWebIDAPIKey" {

        BeforeEach {
            Add-DarkWebIDBaseURI -BaseURI 'https://api.example.test'
            Add-DarkWebIDAPIKey -UserName $UserName -ApiKey $Password
        }

        It "Tests the organization endpoint with basic authentication" {
            Mock Invoke-WebRequest -ModuleName $ModuleName { New-FakeWebResponse }

            $Result = Test-DarkWebIDAPIKey

            $Result.StatusCode | Should -Be 200
            $Result.URI | Should -Be 'https://api.example.test/services/v2/organization?limit=1'
            $Result.PSObject.Properties.Name | Should -Be @('StatusCode', 'StatusDescription', 'URI')
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter {
                $Method -eq 'GET' -and $Headers['Authorization'] -ceq "Basic $Token" -and $Uri.OriginalString -ceq 'https://api.example.test/services/v2/organization?limit=1'
            }
        }

        It "Uses the defined base URI" {
            Mock Invoke-WebRequest -ModuleName $ModuleName { New-FakeWebResponse }

            (Test-DarkWebIDAPIKey -BaseURI 'https://other.example.test/').URI | Should -Be 'https://other.example.test/services/v2/organization?limit=1'
        }

        It "Returns the status code of a failed request without the password or token" {
            $Exception = [FakeHttpException]::new("Unauthorized $Password $Token")
            $Exception.Response = [PSCustomObject]@{ StatusCode = 401; StatusDescription = 'Unauthorized'; ReasonPhrase = 'Unauthorized' }
            Mock Invoke-WebRequest -ModuleName $ModuleName { throw $Exception }

            $Result = Test-DarkWebIDAPIKey

            $Result.Method | Should -Be 'GET'
            $Result.StatusCode | Should -Be 401
            $Result.StatusDescription | Should -Be 'Unauthorized'
            $Result.Message | Should -Not -BeLike "*$Password*"
            $Result.Message | Should -Not -BeLike "*$Token*"
        }

        It "Returns the status code 0 when there is no response" {
            Mock Invoke-WebRequest -ModuleName $ModuleName { throw [System.InvalidOperationException]::new('No such host') }

            $Result = Test-DarkWebIDAPIKey

            $Result.StatusCode | Should -Be 0
            $Result.Message | Should -BeLike '*No such host*'
        }

        It "Writes an error when the user name & password are not set" {
            Remove-DarkWebIDAPIKey
            Mock Invoke-WebRequest -ModuleName $ModuleName {}

            Test-DarkWebIDAPIKey -ErrorVariable TestError -ErrorAction SilentlyContinue | Should -BeNullOrEmpty
            $TestError | Should -Not -BeNullOrEmpty
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 0 -Exactly
        }

    }

}
