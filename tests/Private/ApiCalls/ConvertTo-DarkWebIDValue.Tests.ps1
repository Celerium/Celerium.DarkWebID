<#
.NOTES
    Copyright 1990-2026 Celerium

    NAME: ConvertTo-DarkWebIDValue.Tests.ps1
    Type: PowerShell

        AUTHOR:  David Schulte
        DATE:    2026-12-30
        EMAIL:   celerium@Celerium.org

.SYNOPSIS
    Pester tests for the ConvertTo-DarkWebIDValue function

.DESCRIPTION
    Pester tests for the ConvertTo-DarkWebIDValue function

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
    Invoke-Pester -Path .\ConvertTo-DarkWebIDValue.Tests.ps1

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

    Context "ConvertTo-DarkWebIDValue" {

        It "Converts the [ <Type> ] name [ <Name> ] to [ <Value> ]" -ForEach @(
            @{ Type = 'Industry'; Name = 'Aerospace & Defense'; Value = 0 }
            @{ Type = 'Industry'; Name = 'High-Tech & IT'; Value = 7 }
            @{ Type = 'Industry'; Name = 'State/Local Government'; Value = 17 }
            @{ Type = 'Industry'; Name = 'Other'; Value = 20 }
            @{ Type = 'EmployeeCount'; Name = '1-10'; Value = 0 }
            @{ Type = 'EmployeeCount'; Name = '251+'; Value = 4 }
            @{ Type = 'NotificationPreference'; Name = 'Never'; Value = 0 }
            @{ Type = 'NotificationPreference'; Name = 'Monthly'; Value = 1 }
            @{ Type = 'NotificationPreference'; Name = 'DailyAndMonthly'; Value = 2 }
            @{ Type = 'DateFormat'; Name = 'M/D/Y'; Value = 0 }
            @{ Type = 'DateFormat'; Name = 'D-M-Y'; Value = 1 }
            @{ Type = 'UserRole'; Name = 'Standard'; Value = 0 }
            @{ Type = 'UserRole'; Name = 'Privileged'; Value = 1 }
            @{ Type = 'RecordStatus'; Name = 'New'; Value = 0 }
            @{ Type = 'RecordStatus'; Name = 'inprogress'; Value = 1 }
            @{ Type = 'RecordStatus'; Name = 'Resolved'; Value = 2 }
            @{ Type = 'RecordStatus'; Name = 'ThirdPartyTracking'; Value = 3 }
            @{ Type = 'RecordStatus'; Name = 'SendingToPSA'; Value = 4 }
            @{ Type = 'RecordStatus'; Name = 'SendingFailed'; Value = 5 }
        ) {
            $Result = ConvertTo-DarkWebIDValue -Type $Type -Name $Name

            $Result | Should -BeOfType [int]
            $Result | Should -Be $Value
        }

        It "Lists the valid names for an unknown name" {
            { ConvertTo-DarkWebIDValue -Type UserRole -Name 'Owner' } | Should -Throw '*Owner*Standard, Privileged*'
        }

        It "Has 21 industries" {
            $Message = try { ConvertTo-DarkWebIDValue -Type Industry -Name 'x' } catch { $_.Exception.Message }

            $Command = Get-Command -Name New-DarkWebIDOrganization
            $Names = ($Command.Parameters['Industry'].Attributes | Where-Object { $_ -is [System.Management.Automation.ValidateSetAttribute] }).ValidValues

            $Names.Count | Should -Be 21
            $Message | Should -BeLike "*$($Names -join ', ')*"
        }

        It "Has the [ DWI ] alias" {
            (Get-Alias -Name 'ConvertTo-DWIValue').ResolvedCommand.Name | Should -Be 'ConvertTo-DarkWebIDValue'
        }

    }

}
