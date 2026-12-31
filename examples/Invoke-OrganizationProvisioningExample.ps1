<#
.NOTES
    Copyright 1990-2026 Celerium

    NAME: Invoke-OrganizationProvisioningExample.ps1
    Type: PowerShell

        AUTHOR:  David Schulte
        DATE:    2026-12-30
        EMAIL:   celerium@Celerium.org

.SYNOPSIS
    Provisions a new Dark Web ID organization with its settings, domains, & first user

.DESCRIPTION
    The Invoke-OrganizationProvisioningExample.ps1 script runs the whole onboarding of a new
    Dark Web ID organization

        1. Creates the organization
        2. Sets the notification preferences of the organization
        3. Sets the reporting preferences of the organization (every report page is included)
        4. Adds the domains to monitor
        5. Creates the first user of the organization, Dark Web ID sends this user a welcome email

    Dark Web ID needs a few seconds before a new organization is available. A request that fails
    with a [ 403 ] or [ 404 ] after the organization was created is sent again after a short wait,
    any other error stops the script

    This script CHANGES data. Run it with -WhatIf first, no request is sent with -WhatIf

.PARAMETER UserName
    The Dark Web ID user name (email address)

    By default the user name that is stored with Add-DarkWebIDAPIKey or
    the DarkWebID_USER_NAME environment variable is used

.PARAMETER ApiKey
    The Dark Web ID password

    By default the password that is stored with Add-DarkWebIDAPIKey or
    the DarkWebID_API_KEY environment variable is used

.PARAMETER Title
    The name of the new organization

.PARAMETER Industry
    The industry of the organization, such as 'Legal'

    Get-Help New-DarkWebIDOrganization -Parameter Industry shows the allowed values

.PARAMETER EmployeeCount
    The number of employees of the organization

.PARAMETER Domain
    The domains to monitor, such as example.com

.PARAMETER FirstName
    The first name of the first user of the organization

.PARAMETER LastName
    The last name of the first user of the organization

.PARAMETER Email
    The email address of the first user of the organization

.PARAMETER Role
    The role of the first user of the organization

    Default value: Standard

.PARAMETER NotificationPreference
    How often the compromise notifications of the organization are sent

    Default value: Monthly

.PARAMETER NotificationEmailAddress
    The email addresses that receive the compromise notifications

    Default value: the value of -Email

.PARAMETER DateFormat
    The date format of the notifications & reports

    Default value: M/D/Y

.EXAMPLE
    .\Invoke-OrganizationProvisioningExample.ps1 -Title 'Contoso' -Industry 'Legal' -EmployeeCount '11-50' -Domain 'example.com' -FirstName 'John' -LastName 'Doe' -Email 'user@example.com' -WhatIf

    Shows every step of the onboarding without sending any request

.EXAMPLE
    .\Invoke-OrganizationProvisioningExample.ps1 -Title 'Contoso' -Industry 'Legal' -EmployeeCount '11-50' -Domain 'example.com', 'example.org' -FirstName 'John' -LastName 'Doe' -Email 'user@example.com'

    Creates the organization Contoso, monitors two domains, & creates its first user

.INPUTS
    N/A

.OUTPUTS
    PSCustomObject

.LINK
    https://celerium.org

#>

#Requires -Version 5.1

[CmdletBinding(SupportsShouldProcess = $true)]
param (
    [Parameter(Mandatory = $false)]
    [string]$UserName,

    [Parameter(Mandatory = $false)]
    [string]$ApiKey,

    [Parameter(Mandatory = $true)]
    [ValidateLength(1, 128)]
    [string]$Title,

    [Parameter(Mandatory = $true)]
    [string]$Industry,

    [Parameter(Mandatory = $true)]
    [ValidateSet('1-10', '11-50', '51-100', '101-250', '251+')]
    [string]$EmployeeCount,

    [Parameter(Mandatory = $true)]
    [ValidateNotNullOrEmpty()]
    [string[]]$Domain,

    [Parameter(Mandatory = $true)]
    [string]$FirstName,

    [Parameter(Mandatory = $true)]
    [string]$LastName,

    [Parameter(Mandatory = $true)]
    [string]$Email,

    [Parameter(Mandatory = $false)]
    [ValidateSet('Standard', 'Privileged')]
    [string]$Role = 'Standard',

    [Parameter(Mandatory = $false)]
    [ValidateSet('Never', 'Monthly', 'DailyAndMonthly')]
    [string]$NotificationPreference = 'Monthly',

    [Parameter(Mandatory = $false)]
    [string[]]$NotificationEmailAddress = $Email,

    [Parameter(Mandatory = $false)]
    [ValidateSet('M/D/Y', 'D-M-Y')]
    [string]$DateFormat = 'M/D/Y'
)

if (-not (Get-Module -Name Celerium.DarkWebID)) { Import-Module -Name Celerium.DarkWebID -ErrorAction Stop }

if ($UserName -and $ApiKey) { Add-DarkWebIDAPIKey -UserName $UserName -ApiKey $ApiKey }

# A new organization is not available right away, only the errors that are caused by that are retried
function Invoke-WhenAvailable {
    param (
        [scriptblock]$ScriptBlock,
        [int]$MaximumAttempts = 6,
        [int]$WaitSeconds = 5
    )

    for ($Attempt = 1; $Attempt -le $MaximumAttempts; $Attempt++) {

        try {
            return & $ScriptBlock
        }
        catch {
            if ($Attempt -eq $MaximumAttempts -or $_.Exception.Message -notmatch '\[ (403|404) \]') { throw }
            Write-Warning "The organization is not available yet, retrying in [ $WaitSeconds ] seconds - Attempt [ $Attempt/$MaximumAttempts ]"
            Start-Sleep -Seconds $WaitSeconds
        }

    }
}

$OrganizationId = $null
$MonitoredDomains = [System.Collections.Generic.List[object]]::new()
$User = $null

# 1. Organization
if ($PSCmdlet.ShouldProcess($Title, 'Create the organization')) {

    $Organization = New-DarkWebIDOrganization -Title $Title -Industry $Industry -EmployeeCount $EmployeeCount -ErrorAction Stop
    $OrganizationId = $Organization.id

    if (-not $OrganizationId) { throw "No organization id was returned for [ $Title ], verify the organization in Dark Web ID" }

    Write-Verbose "Created the organization [ $OrganizationId ]"

}
elseif (-not $WhatIfPreference) {
    # The creation was not confirmed, there is nothing to configure
    return
}

# There is no organization id with -WhatIf because nothing is created
$Target = if ($OrganizationId) { "$Title [ $OrganizationId ]" } else { $Title }

try {

    # 2. Notification preferences (this is a full replacement of the preferences)
    if ($PSCmdlet.ShouldProcess($Target, 'Set the notification preferences')) {

        $NotificationParameters = @{
            OrganizationId          = $OrganizationId
            NotificationPreference  = $NotificationPreference
            CleanBillEmail          = $false
        }
        if ($NotificationPreference -ne 'Never') {
            $NotificationParameters.NotificationDateFormat      = $DateFormat
            $NotificationParameters.NotificationEmailAddress    = $NotificationEmailAddress
        }

        Invoke-WhenAvailable -ScriptBlock { Set-DarkWebIDOrganizationNotification @NotificationParameters -ErrorAction Stop } > $null

    }

    # 3. Reporting preferences
    if ($PSCmdlet.ShouldProcess($Target, 'Set the reporting preferences')) {

        $ReportingParameters = @{
            OrganizationId              = $OrganizationId
            DateFormat                  = $DateFormat
            ExecutiveSummary            = $true
            BenchmarkAverages           = $true
            Monitoring                  = $true
            OrganizationalCompromises   = $true
            Breaches                    = $true
            DarkWebBenefits             = $true
        }

        Invoke-WhenAvailable -ScriptBlock { Set-DarkWebIDOrganizationReportingPreference @ReportingParameters -ErrorAction Stop } > $null

    }

    # 4. Domains
    foreach ($DomainName in $Domain) {

        if ($PSCmdlet.ShouldProcess($Target, "Monitor the domain [ $DomainName ]")) {
            $MonitoredDomains.Add((Invoke-WhenAvailable -ScriptBlock { New-DarkWebIDMonitorDomain -OrganizationId $OrganizationId -Domain $DomainName -ErrorAction Stop }))
        }

    }

    # 5. User
    if ($PSCmdlet.ShouldProcess($Target, "Create the [ $Role ] user [ $Email ] & send a welcome email")) {

        $UserParameters = @{
            OrganizationId  = $OrganizationId
            FirstName       = $FirstName
            LastName        = $LastName
            Email           = $Email
            Role            = $Role
        }

        $User = Invoke-WhenAvailable -ScriptBlock { New-DarkWebIDUser @UserParameters -ErrorAction Stop }

    }

}
catch {
    if ($OrganizationId) { Write-Warning "The organization [ $OrganizationId ] was created but not every step was completed" }
    throw
}

if ($OrganizationId) {

    [PSCustomObject]@{
        OrganizationId  = $OrganizationId
        Title           = $Title
        Domains         = @($MonitoredDomains.value) -join '; '
        UserId          = $User.id
    }

}
