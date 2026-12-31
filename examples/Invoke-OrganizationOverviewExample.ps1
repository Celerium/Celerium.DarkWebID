<#
.NOTES
    Copyright 1990-2026 Celerium

    NAME: Invoke-OrganizationOverviewExample.ps1
    Type: PowerShell

        AUTHOR:  David Schulte
        DATE:    2026-12-30
        EMAIL:   celerium@Celerium.org

.SYNOPSIS
    Shows an overview of the Dark Web ID organizations of a user

.DESCRIPTION
    The Invoke-OrganizationOverviewExample.ps1 script shows the monitored domains, the number of
    compromises, & the notification settings of the Dark Web ID organizations of a user

    The organizations come from the v2 API (integer ids), the domains, compromise counts, &
    notification settings come from the organization summaries of the v1 API (UUIDs). Both are
    joined by the UUID of the organization

    With -Limit only the first organizations are read & one summary is requested for each of
    them, without -Limit every organization & every summary is read page by page

    Only read-only (GET) requests are used

.PARAMETER UserName
    The Dark Web ID user name (email address)

    By default the user name that is stored with Add-DarkWebIDAPIKey or
    the DarkWebID_USER_NAME environment variable is used

.PARAMETER ApiKey
    The Dark Web ID password

    By default the password that is stored with Add-DarkWebIDAPIKey or
    the DarkWebID_API_KEY environment variable is used

.PARAMETER Title
    Only shows the organizations with these names, wildcards are supported

    With -Limit the filter only applies to the organizations that were read

.PARAMETER ActiveOnly
    Only shows the organizations that are active

.PARAMETER Limit
    Only reads the first page with up to this number of organizations

.EXAMPLE
    .\Invoke-OrganizationOverviewExample.ps1

    Shows an overview of every organization of the stored user

.EXAMPLE
    .\Invoke-OrganizationOverviewExample.ps1 -Title 'Contoso*' -ActiveOnly

    Shows the active organizations that have a name that starts with Contoso

.EXAMPLE
    .\Invoke-OrganizationOverviewExample.ps1 -Limit 5 | Format-Table -AutoSize

    Shows an overview of the first 5 organizations as a table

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
    [string[]]$Title,

    [Parameter(Mandatory = $false)]
    [switch]$ActiveOnly,

    [Parameter(Mandatory = $false)]
    [ValidateRange(1, 200)]
    [int]$Limit
)

if (-not (Get-Module -Name Celerium.DarkWebID)) { Import-Module -Name Celerium.DarkWebID -ErrorAction Stop }

if ($UserName -and $ApiKey) { Add-DarkWebIDAPIKey -UserName $UserName -ApiKey $ApiKey }

$IsLimited = $PSBoundParameters.ContainsKey('Limit')

$OrganizationParameters = @{}
if ($IsLimited) { $OrganizationParameters.Limit = $Limit }
else { $OrganizationParameters.AllResults = $true }

$Organizations = @(Get-DarkWebIDOrganization @OrganizationParameters)

if ($Title) {
    $Organizations = @($Organizations | Where-Object {
        $OrganizationTitle = $_.title
        @($Title | Where-Object { $OrganizationTitle -like $_ }).Count -gt 0
    })
}
if ($ActiveOnly) { $Organizations = @($Organizations | Where-Object { $_.status }) }

Write-Output "Found [ $($Organizations.Count) ] Dark Web ID organizations"

# The summaries are looked up by the UUID of the organization
$Summaries = @{}

if ($Organizations.Count -gt 0) {

    if ($IsLimited) {
        foreach ($Organization in $Organizations) {
            try {
                $Summaries[$Organization.uuid] = Get-DarkWebIDOrganizationSummary -OrganizationUuid $Organization.uuid
            }
            catch {
                Write-Warning "No summary for the organization [ $($Organization.id) ] - $($_.Exception.Message)"
            }
        }
    }
    else {
        foreach ($Summary in Get-DarkWebIDOrganizationSummary -AllResults) {
            $Summaries[$Summary.uuid] = $Summary
        }
    }

}

foreach ($Organization in $Organizations) {

    $Summary = $Summaries[$Organization.uuid]

    $CompromiseCount = $null
    if ($Summary) { $CompromiseCount = [int]$Summary.compromise_count }

    [PSCustomObject]@{
        Id                      = $Organization.id
        Title                   = $Organization.title
        Active                  = $Organization.status
        Domains                 = @($Summary.email_domains.search_value) -join '; '
        CompromiseCount         = $CompromiseCount
        NotificationPreference  = $Summary.notification_preferences
        NotificationEmail       = @($Summary.notification_email_addresses) -join '; '
        CleanBillEmail          = $Summary.clean_bill_of_health_email_enabled
    }

}
