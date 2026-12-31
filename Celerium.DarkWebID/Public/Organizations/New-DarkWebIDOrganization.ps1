function New-DarkWebIDOrganization {
<#
    .SYNOPSIS
        Creates a new organization

    .DESCRIPTION
        The New-DarkWebIDOrganization cmdlet invokes the POST method of the /services/v2/organization endpoint

        Provisions a new organization & returns it

        Only the supply chain subscription can be set through the API & only when the subscription
        access of the caller permits it. Since November 5, 2026 the BullPhish ID subscription flags are
        ignored by the API & are therefore not offered by this function

    .PARAMETER Title
        Defines the name of the organization (Max: 128)

    .PARAMETER Industry
        Defines the industry of the organization

    .PARAMETER EmployeeCount
        Defines the number of employees of the organization

        Allowed values:
        '1-10', '11-50', '51-100', '101-250', '251+'

    .PARAMETER SupplyChain
        Defines if the supply chain subscription is enabled

    .EXAMPLE
        New-DarkWebIDOrganization -Title 'Contoso' -Industry 'Legal' -EmployeeCount '11-50'

        Creates the organization Contoso

    .EXAMPLE
        New-DarkWebIDOrganization -Title 'Contoso' -Industry 'Legal' -EmployeeCount '11-50' -SupplyChain $true -WhatIf

        Shows what would be created, nothing is sent to Dark Web ID

    .NOTES
        Endpoint : POST /services/v2/organization

    .LINK
        https://celerium.github.io/Celerium.DarkWebID/site/Organizations/New-DarkWebIDOrganization.html
#>

    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    [Alias('New-DWIOrganization')]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [ValidateLength(1, 128)]
        [string]$Title,

        [Parameter(Mandatory = $true)]
        [ValidateSet(
            'Aerospace & Defense', 'Business & Professional Services', 'Construction & Engineering', 'Education & Research',
            'Energy & Transportation', 'Federal Government', 'Finance & Insurance', 'High-Tech & IT', 'Hospitality', 'Legal',
            'Manufacturing', 'Media & Entertainment', 'Medical & Healthcare', 'Non-Profit Organization', 'Pharmaceutical',
            'Retail & eCommerce', 'Service Provider', 'State/Local Government', 'Systems Integrator', 'Wireless Industry', 'Other'
        )]
        [string]$Industry,

        [Parameter(Mandatory = $true)]
        [ValidateSet('1-10', '11-50', '51-100', '101-250', '251+')]
        [string]$EmployeeCount,

        [Parameter(Mandatory = $false)]
        [bool]$SupplyChain
    )

    begin {

        $FunctionName = $MyInvocation.MyCommand.Name

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $Data = [ordered]@{
            title           = $Title
            industry        = ConvertTo-DarkWebIDValue -Type Industry -Name $Industry
            employee_count  = ConvertTo-DarkWebIDValue -Type EmployeeCount -Name $EmployeeCount
        }
        if ($PSBoundParameters.ContainsKey('SupplyChain')) { $Data['subscriptions'] = @{ supply_chain = $SupplyChain } }

        if ($PSCmdlet.ShouldProcess("Title [ $Title ]", 'New organization')) {

            Invoke-DarkWebIDRequest -Method POST -ResourceURI '/services/v2/organization' -Data $Data | ForEach-Object {
                if ($_.PSObject.Properties['data']) { $_.data } else { $_ }
            }

        }

    }

    end {}

}
