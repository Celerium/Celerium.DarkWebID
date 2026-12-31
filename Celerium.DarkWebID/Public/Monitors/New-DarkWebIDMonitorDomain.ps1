function New-DarkWebIDMonitorDomain {
<#
    .SYNOPSIS
        Adds a domain monitor to an organization

    .DESCRIPTION
        The New-DarkWebIDMonitorDomain cmdlet invokes the POST method of the
        /services/v2/monitor/{organization_id}/domain endpoint

        Starts the monitoring of a domain for the organization & returns the domain monitor

    .PARAMETER OrganizationId
        Defines the id of the organization

    .PARAMETER Domain
        Defines the fully qualified domain name without protocol or path, such as example.com

    .EXAMPLE
        New-DarkWebIDMonitorDomain -OrganizationId 123 -Domain 'example.com'

        Starts monitoring example.com for the organization with the id 123

    .EXAMPLE
        New-DarkWebIDMonitorDomain -OrganizationId 123 -Domain 'example.com' -WhatIf

        Shows what would be added, nothing is sent to Dark Web ID

    .NOTES
        Endpoint : POST /services/v2/monitor/{organization_id}/domain

    .LINK
        https://celerium.github.io/Celerium.DarkWebID/site/Monitors/New-DarkWebIDMonitorDomain.html
#>

    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    [Alias('New-DWIMonitorDomain')]
    param (
        [Parameter(Mandatory = $true, ValueFromPipelineByPropertyName = $true)]
        [Alias('organization_id')]
        [ValidateRange(1, [int]::MaxValue)]
        [int]$OrganizationId,

        [Parameter(Mandatory = $true)]
        [ValidatePattern('^[^\s/\\:@?#]+\.[^\s/\\:@?#]+$')]
        [string]$Domain
    )

    begin {

        $FunctionName = $MyInvocation.MyCommand.Name

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $Data = [ordered]@{ domain = $Domain }

        if ($PSCmdlet.ShouldProcess("Domain [ $Domain ] in OrganizationId [ $OrganizationId ]", 'New domain monitor')) {

            Invoke-DarkWebIDRequest -Method POST -ResourceURI "/services/v2/monitor/$OrganizationId/domain" -Data $Data | ForEach-Object {
                if ($_.PSObject.Properties['data']) { $_.data } else { $_ }
            }

        }

    }

    end {}

}
