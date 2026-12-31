function Get-DarkWebIDCompromise {
<#
    .SYNOPSIS
        Gets the compromises of the user

    .DESCRIPTION
        The Get-DarkWebIDCompromise cmdlet invokes the GET method of the
        /services/compromise.json & /services/compromise/{uuid}.json endpoints

        WARNING: The output can contain leaked passwords & personal data, protect it accordingly &
        do not write it to logs or unprotected files

        The unix timestamps occurred & detected are also returned as the UTC dates
        OccurredUtc & DetectedUtc, use -Raw to return the responses as is

        The compromises are returned without the list wrapper

    .PARAMETER CompromiseUuid
        Defines the uuid of the compromise to return

    .PARAMETER SearchRecordUuid
        Defines the uuids of the search feeds by which to filter the compromises

    .PARAMETER OrganizationUuid
        Defines the uuids of the organizations by which to filter the compromises

    .PARAMETER BeginDate
        Defines the begin of the filter on the imported date, the date is sent as entered

    .PARAMETER EndDate
        Defines the end of the filter on the imported date, the date is sent as entered

    .PARAMETER Sort
        Defines the property to sort the results by

        Allowed values:
        'occurred', 'detected', 'record_type', 'source', 'origin', 'record_status', 'compromise',
        'password_criteria', 'search_value', 'uuid'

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
        Get-DarkWebIDCompromise -BeginDate (Get-Date).AddDays(-30)

        Returns the first page of compromises that were imported in the last 30 days

    .EXAMPLE
        Get-DarkWebIDCompromise -OrganizationUuid '3f2504e0-4f89-41d3-9a0c-0305e82c3301' -Sort detected -Direction DESC -AllResults

        Returns every compromise of an organization, the last detected first

    .EXAMPLE
        Get-DarkWebIDCompromise -CompromiseUuid '3f2504e0-4f89-41d3-9a0c-0305e82c3301'

        Returns one compromise

    .NOTES
        Endpoint : GET /services/compromise.json
        Endpoint : GET /services/compromise/{uuid}.json

    .LINK
        https://celerium.github.io/Celerium.DarkWebID/site/Compromises/Get-DarkWebIDCompromise.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Index')]
    [Alias('Get-DWICompromise')]
    param (
        [Parameter(Mandatory = $true, ValueFromPipelineByPropertyName = $true, ParameterSetName = 'Get')]
        [Alias('Uuid')]
        [ValidatePattern('^[0-9A-Za-z]{8}-([0-9A-Za-z]{4}-){3}[0-9A-Za-z]{12}$')]
        [string]$CompromiseUuid,

        [Parameter(Mandatory = $false, ParameterSetName = 'Index')]
        [ValidatePattern('^[0-9A-Za-z]{8}-([0-9A-Za-z]{4}-){3}[0-9A-Za-z]{12}$')]
        [string[]]$SearchRecordUuid,

        [Parameter(Mandatory = $false, ParameterSetName = 'Index')]
        [ValidatePattern('^[0-9A-Za-z]{8}-([0-9A-Za-z]{4}-){3}[0-9A-Za-z]{12}$')]
        [string[]]$OrganizationUuid,

        [Parameter(Mandatory = $false, ParameterSetName = 'Index')]
        [datetime]$BeginDate,

        [Parameter(Mandatory = $false, ParameterSetName = 'Index')]
        [datetime]$EndDate,

        [Parameter(Mandatory = $false, ParameterSetName = 'Index')]
        [ValidateSet('occurred', 'detected', 'record_type', 'source', 'origin', 'record_status', 'compromise', 'password_criteria', 'search_value', 'uuid')]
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

        $RequestParams = @{ Method = 'GET' }

        if ($PSCmdlet.ParameterSetName -eq 'Get') {
            $RequestParams.ResourceURI = "/services/compromise/$CompromiseUuid.json"
        }
        else {

            $UriFilter = @{}
            if ($PSBoundParameters.ContainsKey('SearchRecordUuid')) { $UriFilter['search_record[]']     = $SearchRecordUuid }
            if ($PSBoundParameters.ContainsKey('OrganizationUuid')) { $UriFilter['organization[]']      = $OrganizationUuid }
            if ($PSBoundParameters.ContainsKey('BeginDate'))        { $UriFilter['beginDate']           = $BeginDate }
            if ($PSBoundParameters.ContainsKey('EndDate'))          { $UriFilter['endDate']             = $EndDate }
            if ($PSBoundParameters.ContainsKey('Sort'))             { $UriFilter['sort']                = $Sort.ToLowerInvariant() }
            if ($PSBoundParameters.ContainsKey('Direction'))        { $UriFilter['direction']           = $Direction.ToUpperInvariant() }
            if ($PSBoundParameters.ContainsKey('Page'))             { $UriFilter['page']                = $Page }
            if ($PSBoundParameters.ContainsKey('Limit'))            { $UriFilter['limit']               = $Limit }
            elseif ($AllResults)                                    { $UriFilter['limit']               = 200 }

            $RequestParams.ResourceURI  = '/services/compromise.json'
            $RequestParams.UriFilter    = $UriFilter
            $RequestParams.AllResults   = $AllResults

        }

        Invoke-DarkWebIDRequest @RequestParams | ForEach-Object {

            if ($Raw) { $_ }
            else {

                $Compromises = if ($PSCmdlet.ParameterSetName -eq 'Get') { $_ } else { $_.list }

                foreach ($Compromise in $Compromises) {

                    foreach ($Property in 'occurred', 'detected') {
                        if ($Compromise.PSObject.Properties[$Property] -and "$($Compromise.$Property)" -match '^\d+$') {
                            $Name = if ($Property -eq 'occurred') { 'OccurredUtc' } else { 'DetectedUtc' }
                            $Utc  = [DateTimeOffset]::FromUnixTimeSeconds([int64]$Compromise.$Property).UtcDateTime
                            $Compromise | Add-Member -NotePropertyName $Name -NotePropertyValue $Utc -Force
                        }
                    }

                    $Compromise

                }

            }

        }

    }

    end {}

}
