function Remove-DarkWebIDMonitorDomain {
<#
    .SYNOPSIS
        Removes a domain monitor from an organization

    .DESCRIPTION
        The Remove-DarkWebIDMonitorDomain cmdlet invokes the DELETE method of the
        /services/v2/monitor/{organization_id}/domain/{domain_id} endpoint

        Stops the monitoring of the domain. All compromises that are related to the domain are also
        removed from the compromise list

    .PARAMETER OrganizationId
        Defines the id of the organization

    .PARAMETER DomainId
        Defines the id of the domain monitor (24 hexadecimal characters)

    .EXAMPLE
        Remove-DarkWebIDMonitorDomain -OrganizationId 123 -DomainId '65b37f148ef6d2aa8d03a712'

        Asks for confirmation & then removes the domain monitor & its compromises

    .EXAMPLE
        Get-DarkWebIDMonitorDomain -OrganizationId 123 | Where-Object { $_.value -eq 'example.com' } | Remove-DarkWebIDMonitorDomain -WhatIf

        Shows which domain monitor would be removed

    .NOTES
        Endpoint : DELETE /services/v2/monitor/{organization_id}/domain/{domain_id}

    .LINK
        https://celerium.github.io/Celerium.DarkWebID/site/Monitors/Remove-DarkWebIDMonitorDomain.html
#>

    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    [Alias('Remove-DWIMonitorDomain')]
    param (
        [Parameter(Mandatory = $true, ValueFromPipelineByPropertyName = $true)]
        [Alias('organization_id')]
        [ValidateRange(1, [int]::MaxValue)]
        [int]$OrganizationId,

        [Parameter(Mandatory = $true, ValueFromPipelineByPropertyName = $true)]
        [Alias('id')]
        [ValidatePattern('^[0-9A-Fa-f]{24}$')]
        [string]$DomainId
    )

    begin {

        $FunctionName = $MyInvocation.MyCommand.Name

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        if ($PSCmdlet.ShouldProcess("DomainId [ $DomainId ] in OrganizationId [ $OrganizationId ]", 'Remove domain monitor')) {
            Invoke-DarkWebIDRequest -Method DELETE -ResourceURI "/services/v2/monitor/$OrganizationId/domain/$DomainId"
        }

    }

    end {}

}
