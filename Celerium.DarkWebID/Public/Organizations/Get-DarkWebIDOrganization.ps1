function Get-DarkWebIDOrganization {
<#
    .SYNOPSIS
        Gets the organizations that are directly managed by the user

    .DESCRIPTION
        The Get-DarkWebIDOrganization cmdlet invokes the GET method of the /services/v2/organization endpoint

        Returns a paginated, alphabetically sorted list of the organizations that are directly managed
        by the API user. The id of an organization is used by the other v2 functions

        The organizations are returned without the data wrapper, use -Raw to return the page responses as is

    .PARAMETER Page
        Defines the page of results to return, the first page is 1

    .PARAMETER Limit
        Defines the number of results of a page (1 - 200)

        The API returns 100 results by default

    .PARAMETER AllResults
        Returns the results of every page, 200 results are requested per page unless -Limit is defined

    .PARAMETER Raw
        Returns the page responses of the API as is

    .EXAMPLE
        Get-DarkWebIDOrganization

        Returns the first page of organizations

    .EXAMPLE
        Get-DarkWebIDOrganization -AllResults

        Returns every organization

    .EXAMPLE
        Get-DarkWebIDOrganization -Page 2 -Limit 25 -Raw

        Returns the response of the second page with 25 organizations per page

    .NOTES
        Endpoint : GET /services/v2/organization

    .LINK
        https://celerium.github.io/Celerium.DarkWebID/site/Organizations/Get-DarkWebIDOrganization.html
#>

    [CmdletBinding()]
    [Alias('Get-DWIOrganization')]
    param (
        [Parameter(Mandatory = $false)]
        [ValidateRange(1, [int]::MaxValue)]
        [int]$Page,

        [Parameter(Mandatory = $false)]
        [ValidateRange(1, 200)]
        [int]$Limit,

        [Parameter(Mandatory = $false)]
        [switch]$AllResults,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName = $MyInvocation.MyCommand.Name

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $UriFilter = @{}
        if ($PSBoundParameters.ContainsKey('Page'))     { $UriFilter['page']    = $Page }
        if ($PSBoundParameters.ContainsKey('Limit'))    { $UriFilter['limit']   = $Limit }
        elseif ($AllResults)                            { $UriFilter['limit']   = 200 }

        Invoke-DarkWebIDRequest -Method GET -ResourceURI '/services/v2/organization' -UriFilter $UriFilter -AllResults:$AllResults | ForEach-Object {
            if ($Raw) { $_ }
            else { foreach ($Item in $_.data) { $Item } }
        }

    }

    end {}

}
