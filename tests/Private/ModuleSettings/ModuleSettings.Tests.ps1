<#
.NOTES
    Copyright 1990-2026 Celerium

    NAME: ModuleSettings.Tests.ps1
    Type: PowerShell

        AUTHOR:  David Schulte
        DATE:    2026-12-30
        EMAIL:   celerium@Celerium.org

.SYNOPSIS
    Pester tests for the Dark Web ID module settings functions

.DESCRIPTION
    Pester tests for Export-DarkWebIDModuleSettings, Import-DarkWebIDModuleSettings,
    Get-DarkWebIDModuleSettings, & Remove-DarkWebIDModuleSettings

    The configuration files are only written to the Pester TestDrive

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
    Invoke-Pester -Path .\ModuleSettings.Tests.ps1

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
    $PesterTestName     = (Get-Item -Path $PSCommandPath).Name
    $IsWindowsPlatform  = ($PSEdition -eq 'Desktop' -or $IsWindows)
}

BeforeAll {

    $TestsPath = $PSScriptRoot
    while ($TestsPath -and -not (Test-Path -Path (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1'))) { $TestsPath = Split-Path -Path $TestsPath -Parent }
    . (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1')

    Import-TestModule -ModuleName $ModuleName -Version $Version -BuildTarget $BuildTarget
    Add-TestNetworkGuard -ModuleName $ModuleName

    $UserName   = 'user@example.com'
    $Password   = 'secret-password-1234'

}

AfterAll {
    Remove-TestModule -ModuleName $ModuleName
}

Describe "Testing the [ $BuildTarget ] version of [ $ModuleName ] with [ $PesterTestName ]" {

    BeforeEach {
        $ConfigPath = Join-Path -Path $TestDrive -ChildPath 'Celerium.DarkWebID'
        $ConfigFile = Join-Path -Path $ConfigPath -ChildPath 'config.psd1'

        Remove-Item -Path $ConfigPath -Recurse -Force -ErrorAction SilentlyContinue
        Remove-DarkWebIDAPIKey -WarningAction SilentlyContinue
        Add-DarkWebIDBaseURI -BaseURI 'https://other.example.test'
    }

    AfterEach {
        foreach ($Name in 'DarkWebID_BASE_URI', 'DarkWebID_USER_NAME', 'DarkWebID_API_KEY') { [Environment]::SetEnvironmentVariable($Name, $null) }
    }

    Context "Export-DarkWebIDModuleSettings" {

        It "Throws when the user name & password are not set" {
            { Export-DarkWebIDModuleSettings -ConfigPath $ConfigPath -WarningAction SilentlyContinue } | Should -Throw '*DarkWebIDModuleApiSecretKey*'
            $ConfigFile | Should -Not -Exist
        }

        It "Exports the base URI, the user name, & the encrypted password" {
            Add-DarkWebIDAPIKey -UserName $UserName -ApiKey $Password

            Export-DarkWebIDModuleSettings -ConfigPath $ConfigPath -WarningAction SilentlyContinue

            $ConfigFile | Should -Exist
            $Config = Import-PowerShellDataFile -Path $ConfigFile
            $Config.DarkWebIDModuleBaseUri | Should -Be 'https://other.example.test'
            $Config.DarkWebIDModuleUserName | Should -Be $UserName
            $Config.DarkWebIDModuleApiSecretKey | Should -Not -BeNullOrEmpty
        }

        It "Does not write the password as plain text on Windows" -Skip:(-not $IsWindowsPlatform) {
            Add-DarkWebIDAPIKey -UserName $UserName -ApiKey $Password

            Export-DarkWebIDModuleSettings -ConfigPath $ConfigPath

            Get-Content -Path $ConfigFile -Raw | Should -Not -BeLike "*$Password*"
        }

        It "Uses the defined file name" {
            Add-DarkWebIDAPIKey -UserName $UserName -ApiKey $Password

            Export-DarkWebIDModuleSettings -ConfigPath $ConfigPath -ConfigFile 'MyConfig.psd1' -WarningAction SilentlyContinue

            Join-Path -Path $ConfigPath -ChildPath 'MyConfig.psd1' | Should -Exist
        }

    }

    Context "Import-DarkWebIDModuleSettings" {

        It "Restores the exported settings" {
            Add-DarkWebIDAPIKey -UserName $UserName -ApiKey $Password
            Export-DarkWebIDModuleSettings -ConfigPath $ConfigPath -WarningAction SilentlyContinue
            Remove-DarkWebIDAPIKey
            Remove-DarkWebIDBaseURI

            Import-DarkWebIDModuleSettings -ConfigPath $ConfigPath

            Get-DarkWebIDBaseURI | Should -Be 'https://other.example.test'
            Get-DarkWebIDAPIKey -UserName | Should -Be $UserName
            Get-DarkWebIDAPIKey -AsPlainText | Should -Be $Password
        }

        It "Uses the Dark Web ID server when nothing is configured" {
            Remove-DarkWebIDBaseURI

            Import-DarkWebIDModuleSettings -ConfigPath $ConfigPath

            Get-DarkWebIDBaseURI | Should -Be 'https://secure.darkwebid.com'
            Get-DarkWebIDAPIKey -WarningAction SilentlyContinue | Should -BeNullOrEmpty
        }

        It "Sets the user agent" {
            Import-DarkWebIDModuleSettings -ConfigPath $ConfigPath

            $DarkWebIDModuleUserAgent | Should -BeLike 'Celerium.DarkWebID/*'
        }

        It "Prefers the environment variables over the configuration file" {
            Add-DarkWebIDAPIKey -UserName $UserName -ApiKey $Password
            Export-DarkWebIDModuleSettings -ConfigPath $ConfigPath -WarningAction SilentlyContinue
            Remove-DarkWebIDAPIKey

            $env:DarkWebID_BASE_URI     = 'https://env.example.test'
            $env:DarkWebID_USER_NAME    = 'env@example.com'
            $env:DarkWebID_API_KEY      = 'env-password'

            Import-DarkWebIDModuleSettings -ConfigPath $ConfigPath

            Get-DarkWebIDBaseURI | Should -Be 'https://env.example.test'
            Get-DarkWebIDAPIKey -UserName | Should -Be 'env@example.com'
            Get-DarkWebIDAPIKey -AsPlainText | Should -Be 'env-password'
        }

        It "Does not use the user name of the environment without the password" {
            $env:DarkWebID_USER_NAME    = 'env@example.com'

            Import-DarkWebIDModuleSettings -ConfigPath $ConfigPath

            Get-DarkWebIDAPIKey -WarningAction SilentlyContinue | Should -BeNullOrEmpty
        }

        It "Restores a user name that contains a quote" {
            Add-DarkWebIDAPIKey -UserName "o'brien@example.com" -ApiKey $Password
            Export-DarkWebIDModuleSettings -ConfigPath $ConfigPath -WarningAction SilentlyContinue
            Remove-DarkWebIDAPIKey

            Import-DarkWebIDModuleSettings -ConfigPath $ConfigPath

            Get-DarkWebIDAPIKey -UserName | Should -Be "o'brien@example.com"
        }

        It "Warns when the configuration file is not valid" {
            New-Item -Path $ConfigPath -ItemType Directory -Force | Out-Null
            Set-Content -Path $ConfigFile -Value 'this is not a data file'

            Import-DarkWebIDModuleSettings -ConfigPath $ConfigPath -WarningVariable Warning -WarningAction SilentlyContinue

            $Warning | Should -Not -BeNullOrEmpty
        }

    }

    Context "Get-DarkWebIDModuleSettings" {

        It "Returns the content of the configuration file" {
            Add-DarkWebIDAPIKey -UserName $UserName -ApiKey $Password
            Export-DarkWebIDModuleSettings -ConfigPath $ConfigPath -WarningAction SilentlyContinue

            $Settings = Get-DarkWebIDModuleSettings -ConfigPath $ConfigPath

            $Settings.DarkWebIDModuleUserName | Should -Be $UserName
        }

        It "Returns nothing when there is no configuration file" {
            Get-DarkWebIDModuleSettings -ConfigPath $ConfigPath | Should -BeNullOrEmpty
        }

    }

    Context "Remove-DarkWebIDModuleSettings" {

        BeforeEach {
            Add-DarkWebIDAPIKey -UserName $UserName -ApiKey $Password
            Export-DarkWebIDModuleSettings -ConfigPath $ConfigPath -WarningAction SilentlyContinue
        }

        It "Removes the configuration folder" {
            Remove-DarkWebIDModuleSettings -ConfigPath $ConfigPath | Out-Null

            $ConfigPath | Should -Not -Exist
            Get-DarkWebIDAPIKey -UserName | Should -Be $UserName
        }

        It "Does not remove anything with -WhatIf" {
            Remove-DarkWebIDModuleSettings -ConfigPath $ConfigPath -WhatIf

            $ConfigFile | Should -Exist
        }

        It "Does not remove the folder or call the variable removal functions with -WhatIf & -AndVariables" {
            $WhatIfPath = Join-Path -Path $TestDrive -ChildPath 'WhatIfSettings'
            New-Item -Path $WhatIfPath -ItemType Directory -Force > $null
            Mock Remove-DarkWebIDAPIKey -ModuleName $ModuleName { }
            Mock Remove-DarkWebIDBaseURI -ModuleName $ModuleName { }

            Remove-DarkWebIDModuleSettings -ConfigPath $WhatIfPath -AndVariables -WhatIf *> $null

            $WhatIfPath | Should -Exist
            Should -Invoke Remove-DarkWebIDAPIKey -ModuleName $ModuleName -Times 0 -Exactly
            Should -Invoke Remove-DarkWebIDBaseURI -ModuleName $ModuleName -Times 0 -Exactly
        }

        It "Removes the folder & calls the variable removal functions with -AndVariables" {
            $RemovePath = Join-Path -Path $TestDrive -ChildPath 'RemoveSettings'
            New-Item -Path $RemovePath -ItemType Directory -Force > $null
            Mock Remove-DarkWebIDAPIKey -ModuleName $ModuleName { }
            Mock Remove-DarkWebIDBaseURI -ModuleName $ModuleName { }

            Remove-DarkWebIDModuleSettings -ConfigPath $RemovePath -AndVariables | Out-Null

            $RemovePath | Should -Not -Exist
            Should -Invoke Remove-DarkWebIDAPIKey -ModuleName $ModuleName -Times 1 -Exactly
            Should -Invoke Remove-DarkWebIDBaseURI -ModuleName $ModuleName -Times 1 -Exactly
        }

        It "Also removes the variables with -AndVariables" {
            Remove-DarkWebIDModuleSettings -ConfigPath $ConfigPath -AndVariables | Out-Null

            $ConfigPath | Should -Not -Exist
            Get-Variable -Name 'DarkWebIDModuleApiSecretKey' -Scope Global -ErrorAction SilentlyContinue | Should -BeNullOrEmpty
            Get-Variable -Name 'DarkWebIDModuleBaseUri' -Scope Global -ErrorAction SilentlyContinue | Should -BeNullOrEmpty
        }

        It "Warns when the configuration folder does not exist" {
            Remove-DarkWebIDModuleSettings -ConfigPath $ConfigPath | Out-Null

            Remove-DarkWebIDModuleSettings -ConfigPath $ConfigPath -WarningVariable Warning -WarningAction SilentlyContinue

            $Warning | Should -Not -BeNullOrEmpty
        }

    }

}
