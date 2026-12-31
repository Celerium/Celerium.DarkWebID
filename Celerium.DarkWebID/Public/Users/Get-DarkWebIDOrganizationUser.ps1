function Get-DarkWebIDOrganizationUser {
<#
    .SYNOPSIS
        Gets the users of an organization

    .DESCRIPTION
        The Get-DarkWebIDOrganizationUser cmdlet invokes the GET method of the
        /services/v2/organization/{organization_id}/user endpoint

        Returns a paginated list of the users of the organization, ordered by user id

        The users are returned without the data wrapper, use -Raw to return the page responses as is

    .PARAMETER OrganizationId
        Defines the id of the organization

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
        Get-DarkWebIDOrganizationUser -OrganizationId 123

        Returns the first page of users of the organization with the id 123

    .EXAMPLE
        Get-DarkWebIDOrganization | Get-DarkWebIDOrganizationUser -AllResults

        Returns every user of every organization of the first page

    .NOTES
        Endpoint : GET /services/v2/organization/{organization_id}/user

    .LINK
        https://celerium.github.io/Celerium.DarkWebID/site/Users/Get-DarkWebIDOrganizationUser.html
#>

    [CmdletBinding()]
    [Alias('Get-DWIOrganizationUser')]
    param (
        [Parameter(Mandatory = $true, ValueFromPipeline = $true, ValueFromPipelineByPropertyName = $true)]
        [Alias('organization_id', 'id')]
        [ValidateRange(1, [int]::MaxValue)]
        [int]$OrganizationId,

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

        Invoke-DarkWebIDRequest -Method GET -ResourceURI "/services/v2/organization/$OrganizationId/user" -UriFilter $UriFilter -AllResults:$AllResults | ForEach-Object {
            if ($Raw) { $_ }
            else { foreach ($Item in $_.data) { $Item } }
        }

    }

    end {}

}
