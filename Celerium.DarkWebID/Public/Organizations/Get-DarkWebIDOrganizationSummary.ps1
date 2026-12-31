function Get-DarkWebIDOrganizationSummary {
<#
    .SYNOPSIS
        Gets the monitoring summary of organizations

    .DESCRIPTION
        The Get-DarkWebIDOrganizationSummary cmdlet invokes the GET method of the
        /services/organization.json & /services/organization/{uuid}.json endpoints

        Returns the compromise count & the monitored domains, email addresses, & IP addresses of the
        organizations of the user. These are version 1 endpoints that identify an organization with a uuid

        The organizations are returned without the list wrapper, use -Raw to return the page responses as is

    .PARAMETER OrganizationUuid
        Defines the uuid of the organization to return

    .PARAMETER Sort
        Defines the property to sort the results by

        Allowed values:
        'industry', 'compromise_count', 'title', 'uuid'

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
        Get-DarkWebIDOrganizationSummary -Sort compromise_count -Direction DESC

        Returns the first page of organizations with the most compromises first

    .EXAMPLE
        Get-DarkWebIDOrganization | Get-DarkWebIDOrganizationSummary

        Returns the summary of every organization of the first page

    .NOTES
        Endpoint : GET /services/organization.json
        Endpoint : GET /services/organization/{uuid}.json

    .LINK
        https://celerium.github.io/Celerium.DarkWebID/site/Organizations/Get-DarkWebIDOrganizationSummary.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Index')]
    [Alias('Get-DWIOrganizationSummary')]
    param (
        [Parameter(Mandatory = $true, ValueFromPipelineByPropertyName = $true, ParameterSetName = 'Get')]
        [Alias('Uuid')]
        [ValidatePattern('^[0-9A-Za-z]{8}-([0-9A-Za-z]{4}-){3}[0-9A-Za-z]{12}$')]
        [string]$OrganizationUuid,

        [Parameter(Mandatory = $false, ParameterSetName = 'Index')]
        [ValidateSet('industry', 'compromise_count', 'title', 'uuid')]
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
            Invoke-DarkWebIDRequest -Method GET -ResourceURI "/services/organization/$OrganizationUuid.json"
            return
        }

        $UriFilter = @{}
        if ($PSBoundParameters.ContainsKey('Sort'))         { $UriFilter['sort']        = $Sort.ToLowerInvariant() }
        if ($PSBoundParameters.ContainsKey('Direction'))    { $UriFilter['direction']   = $Direction.ToUpperInvariant() }
        if ($PSBoundParameters.ContainsKey('Page'))         { $UriFilter['page']        = $Page }
        if ($PSBoundParameters.ContainsKey('Limit'))        { $UriFilter['limit']       = $Limit }
        elseif ($AllResults)                                { $UriFilter['limit']       = 200 }

        Invoke-DarkWebIDRequest -Method GET -ResourceURI '/services/organization.json' -UriFilter $UriFilter -AllResults:$AllResults | ForEach-Object {
            if ($Raw) { $_ }
            else { foreach ($Item in $_.list) { $Item } }
        }

    }

    end {}

}
