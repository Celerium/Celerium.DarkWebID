function Set-DarkWebIDOrganizationReportingPreference {
<#
    .SYNOPSIS
        Replaces the report content preferences of an organization

    .DESCRIPTION
        The Set-DarkWebIDOrganizationReportingPreference cmdlet invokes the PUT method of the
        /services/v2/organization/reporting-preferences/{organization_id} endpoint

        This is a full replacement of the report content preferences of a direct organization, every
        value has to be defined

    .PARAMETER OrganizationId
        Defines the id of the organization

    .PARAMETER DateFormat
        Defines the date format of the reports

        Allowed values:
        'M/D/Y', 'D-M-Y'

    .PARAMETER ExecutiveSummary
        Defines if the Dark Web ID Executive Summary page is included

    .PARAMETER BenchmarkAverages
        Defines if the Benchmark Averages page is included

    .PARAMETER Monitoring
        Defines if the Monitoring page is included

    .PARAMETER OrganizationalCompromises
        Defines if the Organizational Compromises page is included

    .PARAMETER Breaches
        Defines if the Breaches page is included

    .PARAMETER DarkWebBenefits
        Defines if the Benefits page is included

    .EXAMPLE
        Set-DarkWebIDOrganizationReportingPreference -OrganizationId 123 -DateFormat 'M/D/Y' -ExecutiveSummary $true -BenchmarkAverages $false -Monitoring $true -OrganizationalCompromises $true -Breaches $true -DarkWebBenefits $false

        Replaces the report content preferences of the organization with the id 123

    .EXAMPLE
        Set-DarkWebIDOrganizationReportingPreference -OrganizationId 123 -DateFormat 'D-M-Y' -ExecutiveSummary $true -BenchmarkAverages $true -Monitoring $true -OrganizationalCompromises $true -Breaches $true -DarkWebBenefits $true -WhatIf

        Shows what would be changed, nothing is sent to Dark Web ID

    .NOTES
        Endpoint : PUT /services/v2/organization/reporting-preferences/{organization_id}

    .LINK
        https://celerium.github.io/Celerium.DarkWebID/site/Organizations/Set-DarkWebIDOrganizationReportingPreference.html
#>

    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    [Alias('Set-DWIOrganizationReportingPreference')]
    param (
        [Parameter(Mandatory = $true, ValueFromPipelineByPropertyName = $true)]
        [Alias('organization_id')]
        [ValidateRange(1, [int]::MaxValue)]
        [int]$OrganizationId,

        [Parameter(Mandatory = $true)]
        [ValidateSet('M/D/Y', 'D-M-Y')]
        [string]$DateFormat,

        [Parameter(Mandatory = $true)]
        [bool]$ExecutiveSummary,

        [Parameter(Mandatory = $true)]
        [bool]$BenchmarkAverages,

        [Parameter(Mandatory = $true)]
        [bool]$Monitoring,

        [Parameter(Mandatory = $true)]
        [bool]$OrganizationalCompromises,

        [Parameter(Mandatory = $true)]
        [bool]$Breaches,

        [Parameter(Mandatory = $true)]
        [bool]$DarkWebBenefits
    )

    begin {

        $FunctionName = $MyInvocation.MyCommand.Name

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $Data = [ordered]@{
            date_format                     = ConvertTo-DarkWebIDValue -Type DateFormat -Name $DateFormat
            dw_executive_summary            = $ExecutiveSummary
            dw_benchmark_averages           = $BenchmarkAverages
            dw_monitoring                   = $Monitoring
            dw_organizational_compromises   = $OrganizationalCompromises
            dw_breaches                     = $Breaches
            darkweb_benefits                = $DarkWebBenefits
        }

        if ($PSCmdlet.ShouldProcess("OrganizationId [ $OrganizationId ]", 'Set organization reporting preferences')) {

            Invoke-DarkWebIDRequest -Method PUT -ResourceURI "/services/v2/organization/reporting-preferences/$OrganizationId" -Data $Data | ForEach-Object {
                if ($_.PSObject.Properties['data']) { $_.data } else { $_ }
            }

        }

    }

    end {}

}
