<#
.NOTES
    Copyright 1990-2026 Celerium

    NAME: Invoke-CompromiseReportExample.ps1
    Type: PowerShell

        AUTHOR:  David Schulte
        DATE:    2026-12-30
        EMAIL:   celerium@Celerium.org

.SYNOPSIS
    Returns (and optionally exports to CSV) the compromises of a date range

.DESCRIPTION
    The Invoke-CompromiseReportExample.ps1 script gets the compromises that Dark Web ID
    imported in a date range, for every organization or only for the organizations you define

    The leaked passwords & the personal data (pii_hit) of the compromises are NOT part of the
    output unless -IncludePassword is used. Even without them the output holds personal data,
    such as email addresses, so handle the output & any exported file with care

    Only read-only (GET) requests are used

.PARAMETER UserName
    The Dark Web ID user name (email address)

    By default the user name that is stored with Add-DarkWebIDAPIKey or
    the DarkWebID_USER_NAME environment variable is used

.PARAMETER ApiKey
    The Dark Web ID password

    By default the password that is stored with Add-DarkWebIDAPIKey or
    the DarkWebID_API_KEY environment variable is used

.PARAMETER BeginDate
    Gets the compromises that were imported on or after this date

    Default value: 30 days ago

.PARAMETER EndDate
    Gets the compromises that were imported on or before this date

    A date without a time is midnight at the start of that day

    Default value: now

.PARAMETER OrganizationUuid
    Only gets the compromises of the organizations with these UUIDs

.PARAMETER Limit
    Only gets the first page with up to this number of compromises

    When not defined every compromise of the date range is returned

.PARAMETER Path
    The path of the CSV file to export the compromises to

    When not defined the compromises are only returned

.PARAMETER IncludePassword
    Also returns the leaked passwords & the personal data (pii_hit) of the compromises

.EXAMPLE
    .\Invoke-CompromiseReportExample.ps1

    Returns the compromises of the last 30 days without passwords & personal data (pii_hit)

.EXAMPLE
    .\Invoke-CompromiseReportExample.ps1 -BeginDate (Get-Date).AddDays(-7) -Path .\Compromises.csv

    Exports the compromises of the last 7 days to a CSV file

.EXAMPLE
    .\Invoke-CompromiseReportExample.ps1 -OrganizationUuid '3f2504e0-4f89-41d3-9a0c-0305e82c3301' -Limit 25

    Returns up to 25 compromises of one organization

.INPUTS
    N/A

.OUTPUTS
    PSCustomObject

.LINK
    https://celerium.org

#>

#Requires -Version 5.1

[CmdletBinding()]
param (
    [Parameter(Mandatory = $false)]
    [string]$UserName,

    [Parameter(Mandatory = $false)]
    [string]$ApiKey,

    [Parameter(Mandatory = $false)]
    [datetime]$BeginDate = (Get-Date).AddDays(-30),

    [Parameter(Mandatory = $false)]
    [datetime]$EndDate = (Get-Date),

    [Parameter(Mandatory = $false)]
    [string[]]$OrganizationUuid,

    [Parameter(Mandatory = $false)]
    [ValidateRange(1, 200)]
    [int]$Limit,

    [Parameter(Mandatory = $false)]
    [string]$Path,

    [Parameter(Mandatory = $false)]
    [switch]$IncludePassword
)

if (-not (Get-Module -Name Celerium.DarkWebID)) { Import-Module -Name Celerium.DarkWebID -ErrorAction Stop }

if ($UserName -and $ApiKey) { Add-DarkWebIDAPIKey -UserName $UserName -ApiKey $ApiKey }

$CompromiseParameters = @{
    BeginDate   = $BeginDate
    EndDate     = $EndDate
}
if ($OrganizationUuid) { $CompromiseParameters.OrganizationUuid = $OrganizationUuid }

if ($PSBoundParameters.ContainsKey('Limit')) { $CompromiseParameters.Limit = $Limit }
else { $CompromiseParameters.AllResults = $true }

# Only the listed properties are returned, so passwords & personal data are never part of the output by accident
$Properties = @(
    'uuid', 'OccurredUtc', 'DetectedUtc', 'search_value', 'record_type', 'compromise', 'source', 'origin',
    'password_status_name', 'hash_type', 'record_status', 'organization', 'search_record'
)

if ($IncludePassword) {
    Write-Warning "The output holds leaked passwords & personal data"
    $Properties += 'password'
    $Properties += @{ Name = 'pii_hit'; Expression = { if ($_.pii_hit) { ConvertTo-Json -InputObject $_.pii_hit -Compress } } }
}

$Compromises = @(Get-DarkWebIDCompromise @CompromiseParameters | Select-Object -Property $Properties)

Write-Output "Found [ $($Compromises.Count) ] compromises between [ $BeginDate ] and [ $EndDate ]"

if ($Path -and $Compromises.Count -gt 0) {
    $Compromises | Export-Csv -Path $Path -NoTypeInformation -Encoding UTF8
    Write-Output "Exported the compromises to [ $Path ]"
}

$Compromises
