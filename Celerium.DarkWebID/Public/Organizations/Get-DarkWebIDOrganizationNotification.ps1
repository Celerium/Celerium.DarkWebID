function Get-DarkWebIDOrganizationNotification {
<#
    .SYNOPSIS
        Gets the notification preferences of an organization

    .DESCRIPTION
        The Get-DarkWebIDOrganizationNotification cmdlet invokes the GET method of the
        /services/v2/organization/notification/{organization_id} endpoint

        Returns the notification preference, the date format, the notification email addresses, & the
        Clean Bill of Health settings of the organization

    .PARAMETER OrganizationId
        Defines the id of the organization

    .PARAMETER Raw
        Returns the response of the API as is

    .EXAMPLE
        Get-DarkWebIDOrganizationNotification -OrganizationId 123

        Returns the notification preferences of the organization with the id 123

    .EXAMPLE
        Get-DarkWebIDOrganization | Get-DarkWebIDOrganizationNotification

        Returns the notification preferences of every organization of the first page

    .NOTES
        Endpoint : GET /services/v2/organization/notification/{organization_id}

    .LINK
        https://celerium.github.io/Celerium.DarkWebID/site/Organizations/Get-DarkWebIDOrganizationNotification.html
#>

    [CmdletBinding()]
    [Alias('Get-DWIOrganizationNotification')]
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

        Invoke-DarkWebIDRequest -Method GET -ResourceURI "/services/v2/organization/notification/$OrganizationId" | ForEach-Object {
            if ($Raw -or -not $_.PSObject.Properties['data']) { $_ } else { $_.data }
        }

    }

    end {}

}
