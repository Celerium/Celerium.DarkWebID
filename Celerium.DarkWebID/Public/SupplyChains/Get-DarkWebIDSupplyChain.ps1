function Get-DarkWebIDSupplyChain {
<#
    .SYNOPSIS
        Gets the supply chain companies of the user

    .DESCRIPTION
        The Get-DarkWebIDSupplyChain cmdlet invokes the GET method of the
        /services/supplychain.json & /services/supplychain/{uuid}.json endpoints

        Returns the supply chain companies of the user with their compromise count & monitored feeds

        The companies are returned without the list wrapper, use -Raw to return the page responses as is

    .PARAMETER SupplyChainUuid
        Defines the uuid of the supply chain company to return

    .PARAMETER Sort
        Defines the property to sort the results by

        Allowed values:
        'field_ip_addresses', 'field_email_domains', 'field_industry', 'field_supply_org_type',
        'field_compromise_count', 'title', 'uuid'

    .PARAMETER Direction
        Defines the direction of the sort, it has no effect unless -Sort is defined

        Allowed values:
        'ASC', 'DESC'

    .PARAMETER Page
        Defines the page of results to return, the first page is 0

        The API returns 404 (Not Found) for a page past the last one

    .PARAMETER Limit
        Defines the number of results of a page (1 - 200)

        The API returns 200 results by default

    .PARAMETER AllResults
        Returns the results of every page, 200 results are requested per page unless -Limit is defined

    .PARAMETER Raw
        Returns the responses of the API as is

    .EXAMPLE
        Get-DarkWebIDSupplyChain

        Returns the first page of supply chain companies

    .EXAMPLE
        Get-DarkWebIDSupplyChain -SupplyChainUuid '3f2504e0-4f89-41d3-9a0c-0305e82c3301'

        Returns one supply chain company

    .NOTES
        Endpoint : GET /services/supplychain.json
        Endpoint : GET /services/supplychain/{uuid}.json

    .LINK
        https://celerium.github.io/Celerium.DarkWebID/site/SupplyChains/Get-DarkWebIDSupplyChain.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Index')]
    [Alias('Get-DWISupplyChain')]
    param (
        [Parameter(Mandatory = $true, ValueFromPipelineByPropertyName = $true, ParameterSetName = 'Get')]
        [Alias('Uuid')]
        [ValidatePattern('^[0-9A-Za-z]{8}-([0-9A-Za-z]{4}-){3}[0-9A-Za-z]{12}$')]
        [string]$SupplyChainUuid,

        [Parameter(Mandatory = $false, ParameterSetName = 'Index')]
        [ValidateSet('field_ip_addresses', 'field_email_domains', 'field_industry', 'field_supply_org_type', 'field_compromise_count', 'title', 'uuid')]
        [string]$Sort,

        [Parameter(Mandatory = $false, ParameterSetName = 'Index')]
        [ValidateSet('ASC', 'DESC')]
        [string]$Direction,

        [Parameter(Mandatory = $false, ParameterSetName = 'Index')]
        [ValidateRange(0, [int]::MaxValue)]
        [int]$Page,

        [Parameter(Mandatory = $false, ParameterSetName = 'Index')]
        [ValidateRange(1, 200)]
        [int]$Limit,

        [Parameter(Mandatory = $false, ParameterSetName = 'Index')]
        [switch]$AllResults,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName = $MyInvocation.MyCommand.Name

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        if ($PSCmdlet.ParameterSetName -eq 'Get') {
            Invoke-DarkWebIDRequest -Method GET -ResourceURI "/services/supplychain/$SupplyChainUuid.json"
            return
        }

        $UriFilter = @{}
        if ($PSBoundParameters.ContainsKey('Sort'))         { $UriFilter['sort']        = $Sort.ToLowerInvariant() }
        if ($PSBoundParameters.ContainsKey('Direction'))    { $UriFilter['direction']   = $Direction.ToUpperInvariant() }
        if ($PSBoundParameters.ContainsKey('Page'))         { $UriFilter['page']        = $Page }
        if ($PSBoundParameters.ContainsKey('Limit'))        { $UriFilter['limit']       = $Limit }
        elseif ($AllResults)                                { $UriFilter['limit']       = 200 }

        Invoke-DarkWebIDRequest -Method GET -ResourceURI '/services/supplychain.json' -UriFilter $UriFilter -AllResults:$AllResults | ForEach-Object {
            if ($Raw) { $_ }
            else { foreach ($Item in $_.list) { $Item } }
        }

    }

    end {}

}
