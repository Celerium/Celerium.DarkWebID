<#
.NOTES
    Copyright 1990-2026 Celerium

    NAME: BaseUri.Tests.ps1
    Type: PowerShell

        AUTHOR:  David Schulte
        DATE:    2026-12-30
        EMAIL:   celerium@Celerium.org

.SYNOPSIS
    Pester tests for the Dark Web ID base URI functions

.DESCRIPTION
    Pester tests for Add-DarkWebIDBaseURI, Get-DarkWebIDBaseURI, & Remove-DarkWebIDBaseURI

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
    Invoke-Pester -Path .\BaseUri.Tests.ps1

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

}

AfterAll {
    Remove-TestModule -ModuleName $ModuleName
}

Describe "Testing the [ $BuildTarget ] version of [ $ModuleName ] with [ $PesterTestName ]" {

    Context "Add-DarkWebIDBaseURI" {

        It "Uses the Dark Web ID server by default" {
            Add-DarkWebIDBaseURI

            Get-DarkWebIDBaseURI | Should -Be 'https://secure.darkwebid.com'
        }

        It "Uses the Dark Web ID server after the module is imported" {
            Import-TestModule -ModuleName $ModuleName -Version $Version -BuildTarget $BuildTarget

            Get-DarkWebIDBaseURI | Should -Be 'https://secure.darkwebid.com'
        }

        It "Removes the trailing slash" {
            Add-DarkWebIDBaseURI -BaseURI 'https://other.example.test/'

            Get-DarkWebIDBaseURI | Should -Be 'https://other.example.test'
        }

        It "Accepts the base URI from the pipeline" {
            'https://other.example.test' | Add-DarkWebIDBaseURI

            Get-DarkWebIDBaseURI | Should -Be 'https://other.example.test'
        }

        It "Does not accept [ <Uri> ]" -ForEach @(
            @{ Uri = 'http://secure.darkwebid.com' }
            @{ Uri = 'secure.darkwebid.com' }
            @{ Uri = 'ftp://secure.darkwebid.com' }
        ) {
            { Add-DarkWebIDBaseURI -BaseURI $Uri } | Should -Throw '*not valid*'
        }

        It "Uses the standard [ BaseURI ] parameter name" {
            @((Get-Command -Name Add-DarkWebIDBaseURI).Parameters.Keys) -ccontains 'BaseURI' | Should -BeTrue
            @((Get-Command -Name Test-DarkWebIDAPIKey).Parameters.Keys) -ccontains 'BaseURI' | Should -BeTrue
        }

        It "Has the [ Set ] aliases" {
            foreach ($Alias in 'Set-DarkWebIDBaseURI', 'Add-DWIBaseURI', 'Set-DWIBaseURI') {
                (Get-Alias -Name $Alias).ResolvedCommand.Name | Should -Be 'Add-DarkWebIDBaseURI'
            }
        }

    }

    Context "Remove-DarkWebIDBaseURI" {

        It "Removes the base URI" {
            Add-DarkWebIDBaseURI

            Remove-DarkWebIDBaseURI

            Get-Variable -Name 'DarkWebIDModuleBaseUri' -Scope Global -ErrorAction SilentlyContinue | Should -BeNullOrEmpty
        }

        It "Warns when the base URI is not set" {
            Remove-DarkWebIDBaseURI -WarningAction SilentlyContinue

            Get-DarkWebIDBaseURI -WarningVariable Warning -WarningAction SilentlyContinue | Should -BeNullOrEmpty
            $Warning | Should -Not -BeNullOrEmpty
        }

    }

}
