function Get-DarkWebIDLiveSearch {
<#
    .SYNOPSIS
        Searches the live data for an email address or domain

    .DESCRIPTION
        The Get-DarkWebIDLiveSearch cmdlet invokes the GET method of the /services/livesearch.json endpoint

        Returns the compromises that are found for the search value

        WARNING: The output can contain leaked passwords & personal data, protect it accordingly &
        do not write it to logs or unprotected files

        The results are returned without the list wrapper, use -Raw to return the page responses as is

    .PARAMETER Search
        Defines the email address or domain to search for

    .PARAMETER AllResults
        Returns the results of every page

    .PARAMETER Raw
        Returns the page responses of the API as is

    .EXAMPLE
        Get-DarkWebIDLiveSearch -Search 'example.com'

        Returns the first page of results of the domain example.com

    .EXAMPLE
        Get-DarkWebIDLiveSearch -Search 'user@example.com' -AllResults

        Returns every result of an email address

    .NOTES
        Endpoint : GET /services/livesearch.json

    .LINK
        https://celerium.github.io/Celerium.DarkWebID/site/LiveSearch/Get-DarkWebIDLiveSearch.html
#>

    [CmdletBinding()]
    [Alias('Get-DWILiveSearch')]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Search,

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

        Invoke-DarkWebIDRequest -Method GET -ResourceURI '/services/livesearch.json' -UriFilter @{ search = $Search } -AllResults:$AllResults | ForEach-Object {
            if ($Raw) { $_ }
            else { foreach ($Item in $_.list) { $Item } }
        }

    }

    end {}

}
