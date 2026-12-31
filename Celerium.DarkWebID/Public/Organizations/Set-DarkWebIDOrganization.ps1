function Set-DarkWebIDOrganization {
<#
    .SYNOPSIS
        Updates an organization

    .DESCRIPTION
        The Set-DarkWebIDOrganization cmdlet invokes the PATCH method of the
        /services/v2/organization/{organization_id} endpoint

        Updates only the defined fields of the organization & returns it, at least one field must be defined

        Only the supply chain subscription can be set through the API & only when the subscription
        access of the caller permits it. Since November 5, 2026 the BullPhish ID subscription flags are
        ignored by the API & are therefore not offered by this function

    .PARAMETER OrganizationId
        Defines the id of the organization to update

    .PARAMETER Title
        Defines the new name of the organization (Max: 128)

    .PARAMETER Industry
        Defines the industry of the organization

    .PARAMETER EmployeeCount
        Defines the number of employees of the organization

        Allowed values:
        '1-10', '11-50', '51-100', '101-250', '251+'

    .PARAMETER Status
        Defines the status of the organization

    .PARAMETER SupplyChain
        Defines if the supply chain subscription is enabled

    .EXAMPLE
        Set-DarkWebIDOrganization -OrganizationId 123 -Title 'Contoso Ltd'

        Renames the organization with the id 123

    .EXAMPLE
        Set-DarkWebIDOrganization -OrganizationId 123 -Status $false -WhatIf

        Shows what would be updated, nothing is sent to Dark Web ID

    .NOTES
        Endpoint : PATCH /services/v2/organization/{organization_id}

    .LINK
        https://celerium.github.io/Celerium.DarkWebID/site/Organizations/Set-DarkWebIDOrganization.html
#>

    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    [Alias('Set-DWIOrganization')]
    param (
        [Parameter(Mandatory = $true, ValueFromPipelineByPropertyName = $true)]
        [Alias('organization_id')]
        [ValidateRange(1, [int]::MaxValue)]
        [int]$OrganizationId,

        [Parameter(Mandatory = $false)]
        [ValidateNotNullOrEmpty()]
        [ValidateLength(1, 128)]
        [string]$Title,

        [Parameter(Mandatory = $false)]
        [ValidateSet(
            'Aerospace & Defense', 'Business & Professional Services', 'Construction & Engineering', 'Education & Research',
            'Energy & Transportation', 'Federal Government', 'Finance & Insurance', 'High-Tech & IT', 'Hospitality', 'Legal',
            'Manufacturing', 'Media & Entertainment', 'Medical & Healthcare', 'Non-Profit Organization', 'Pharmaceutical',
            'Retail & eCommerce', 'Service Provider', 'State/Local Government', 'Systems Integrator', 'Wireless Industry', 'Other'
        )]
        [string]$Industry,

        [Parameter(Mandatory = $false)]
        [ValidateSet('1-10', '11-50', '51-100', '101-250', '251+')]
        [string]$EmployeeCount,

        [Parameter(Mandatory = $false)]
        [bool]$Status,

        [Parameter(Mandatory = $false)]
        [bool]$SupplyChain
    )

    begin {

        $FunctionName = $MyInvocation.MyCommand.Name

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $Data = [ordered]@{}
        if ($PSBoundParameters.ContainsKey('Title'))            { $Data['title']            = $Title }
        if ($PSBoundParameters.ContainsKey('Industry'))         { $Data['industry']         = ConvertTo-DarkWebIDValue -Type Industry -Name $Industry }
        if ($PSBoundParameters.ContainsKey('EmployeeCount'))    { $Data['employee_count']   = ConvertTo-DarkWebIDValue -Type EmployeeCount -Name $EmployeeCount }
        if ($PSBoundParameters.ContainsKey('Status'))           { $Data['status']           = $Status }
        if ($PSBoundParameters.ContainsKey('SupplyChain'))      { $Data['subscriptions']    = @{ supply_chain = $SupplyChain } }

        if ($Data.Count -eq 0) {
            throw "Nothing to update for the organization [ $OrganizationId ], define at least one of [ Title, Industry, EmployeeCount, Status, SupplyChain ]"
        }

        if ($PSCmdlet.ShouldProcess("OrganizationId [ $OrganizationId ]", 'Set organization')) {

            Invoke-DarkWebIDRequest -Method PATCH -ResourceURI "/services/v2/organization/$OrganizationId" -Data $Data | ForEach-Object {
                if ($_.PSObject.Properties['data']) { $_.data } else { $_ }
            }

        }

    }

    end {}

}
