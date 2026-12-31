function Get-DarkWebIDOrganizationReportingPreference {
<#
    .SYNOPSIS
        Gets the report content preferences of an organization

    .DESCRIPTION
        The Get-DarkWebIDOrganizationReportingPreference cmdlet invokes the GET method of the
        /services/v2/organization/reporting-preferences/{organization_id} endpoint

        Returns the date format & the pages that are included in the reports of the organization

    .PARAMETER OrganizationId
        Defines the id of the organization

    .PARAMETER Raw
        Returns the response of the API as is

    .EXAMPLE
        Get-DarkWebIDOrganizationReportingPreference -OrganizationId 123

        Returns the report content preferences of the organization with the id 123

    .EXAMPLE
        Get-DarkWebIDOrganization | Get-DarkWebIDOrganizationReportingPreference

        Returns the report content preferences of every organization of the first page

    .NOTES
        Endpoint : GET /services/v2/organization/reporting-preferences/{organization_id}

    .LINK
        https://celerium.github.io/Celerium.DarkWebID/site/Organizations/Get-DarkWebIDOrganizationReportingPreference.html
#>

    [CmdletBinding()]
    [Alias('Get-DWIOrganizationReportingPreference')]
    param (
        [Parameter(Mandatory = $true, ValueFromPipeline = $true, ValueFromPipelineByPropertyName = $true)]
        [Alias('organization_id', 'id')]
        [ValidateRange(1, [int]::MaxValue)]
        [int]$OrganizationId,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName = $MyInvocation.MyCommand.Name

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        Invoke-DarkWebIDRequest -Method GET -ResourceURI "/services/v2/organization/reporting-preferences/$OrganizationId" | ForEach-Object {
            if ($Raw -or -not $_.PSObject.Properties['data']) { $_ } else { $_.data }
        }

    }

    end {}

}
