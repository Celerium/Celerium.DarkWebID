function Remove-DarkWebIDOrganization {
<#
    .SYNOPSIS
        Permanently deletes an organization

    .DESCRIPTION
        The Remove-DarkWebIDOrganization cmdlet invokes the DELETE method of the
        /services/v2/organization/{organization_id} endpoint

        The organization is permanently deleted, this can not be undone

        The API returns 204 even when the organization does not exist or is outside of the scope of
        the caller, so no error does not prove that something was deleted

        The id must be defined with the parameter, it is never taken from the pipeline so that an
        object of another type can never select what is deleted

    .PARAMETER OrganizationId
        Defines the id of the organization to delete

    .EXAMPLE
        Remove-DarkWebIDOrganization -OrganizationId 123

        Asks for confirmation & then deletes the organization with the id 123

    .EXAMPLE
        Remove-DarkWebIDOrganization -OrganizationId 123 -WhatIf

        Shows what would be deleted, nothing is sent to Dark Web ID

    .NOTES
        Endpoint : DELETE /services/v2/organization/{organization_id}

    .LINK
        https://celerium.github.io/Celerium.DarkWebID/site/Organizations/Remove-DarkWebIDOrganization.html
#>

    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    [Alias('Remove-DWIOrganization')]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateRange(1, [int]::MaxValue)]
        [int]$OrganizationId
    )

    begin {

        $FunctionName = $MyInvocation.MyCommand.Name

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        if ($PSCmdlet.ShouldProcess("OrganizationId [ $OrganizationId ]", 'Remove organization')) {
            Invoke-DarkWebIDRequest -Method DELETE -ResourceURI "/services/v2/organization/$OrganizationId"
        }

    }

    end {}

}
