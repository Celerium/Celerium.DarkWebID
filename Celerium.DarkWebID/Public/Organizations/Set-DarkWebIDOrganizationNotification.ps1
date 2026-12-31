function Set-DarkWebIDOrganizationNotification {
<#
    .SYNOPSIS
        Replaces the notification preferences of an organization

    .DESCRIPTION
        The Set-DarkWebIDOrganizationNotification cmdlet invokes the PUT method of the
        /services/v2/organization/notification/{organization_id} endpoint

        This is a full replacement of the notification preferences, anything that is not defined is
        not sent & therefore not kept

        The following rules of the API are checked before a request is made:
            NotificationDateFormat is required when the NotificationPreference is Monthly or
            DailyAndMonthly, or when CleanBillEmail is true
            NotificationEmailAddress is required when the NotificationPreference is Monthly or DailyAndMonthly
            CleanBillEmailAddress is required when CleanBillEmail is true

    .PARAMETER OrganizationId
        Defines the id of the organization

    .PARAMETER NotificationPreference
        Defines how often notifications are sent

        Allowed values:
        'Never', 'Monthly', 'DailyAndMonthly'

    .PARAMETER CleanBillEmail
        Defines if Clean Bill of Health emails are sent

    .PARAMETER NotificationDateFormat
        Defines the date format of the notifications

        Allowed values:
        'M/D/Y', 'D-M-Y'

    .PARAMETER NotificationEmailAddress
        Defines the email addresses that receive the notifications

    .PARAMETER CleanBillEmailAddress
        Defines the email addresses that receive the Clean Bill of Health emails

    .PARAMETER CleanBillEmailReplyTo
        Defines the reply-to email address of the Clean Bill of Health emails

    .EXAMPLE
        Set-DarkWebIDOrganizationNotification -OrganizationId 123 -NotificationPreference Never -CleanBillEmail $false

        Disables every notification of the organization

    .EXAMPLE
        Set-DarkWebIDOrganizationNotification -OrganizationId 123 -NotificationPreference Monthly -CleanBillEmail $false -NotificationDateFormat 'M/D/Y' -NotificationEmailAddress 'user@example.com'

        Sends a monthly notification to user@example.com

    .NOTES
        Endpoint : PUT /services/v2/organization/notification/{organization_id}

    .LINK
        https://celerium.github.io/Celerium.DarkWebID/site/Organizations/Set-DarkWebIDOrganizationNotification.html
#>

    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    [Alias('Set-DWIOrganizationNotification')]
    param (
        [Parameter(Mandatory = $true, ValueFromPipelineByPropertyName = $true)]
        [Alias('organization_id')]
        [ValidateRange(1, [int]::MaxValue)]
        [int]$OrganizationId,

        [Parameter(Mandatory = $true)]
        [ValidateSet('Never', 'Monthly', 'DailyAndMonthly')]
        [string]$NotificationPreference,

        [Parameter(Mandatory = $true)]
        [bool]$CleanBillEmail,

        [Parameter(Mandatory = $false)]
        [ValidateSet('M/D/Y', 'D-M-Y')]
        [string]$NotificationDateFormat,

        [Parameter(Mandatory = $false)]
        [ValidateNotNullOrEmpty()]
        [string[]]$NotificationEmailAddress,

        [Parameter(Mandatory = $false)]
        [ValidateNotNullOrEmpty()]
        [string[]]$CleanBillEmailAddress,

        [Parameter(Mandatory = $false)]
        [ValidateNotNullOrEmpty()]
        [string]$CleanBillEmailReplyTo
    )

    begin {

        $FunctionName = $MyInvocation.MyCommand.Name

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $Notifies = $NotificationPreference -ne 'Never'

        $Missing = @(
            if (($Notifies -or $CleanBillEmail) -and -not $PSBoundParameters.ContainsKey('NotificationDateFormat'))  { 'NotificationDateFormat' }
            if ($Notifies -and -not $PSBoundParameters.ContainsKey('NotificationEmailAddress'))                      { 'NotificationEmailAddress' }
            if ($CleanBillEmail -and -not $PSBoundParameters.ContainsKey('CleanBillEmailAddress'))                   { 'CleanBillEmailAddress' }
        )
        if ($Missing.Count -gt 0) {
            throw "The parameters [ $($Missing -join ', ') ] are required when the NotificationPreference is [ $NotificationPreference ] & CleanBillEmail is [ $CleanBillEmail ]"
        }

        $Data = [ordered]@{
            notification_preference = ConvertTo-DarkWebIDValue -Type NotificationPreference -Name $NotificationPreference
            clean_bill_email        = $CleanBillEmail
        }
        if ($PSBoundParameters.ContainsKey('NotificationDateFormat'))   { $Data['notification_date_format']     = ConvertTo-DarkWebIDValue -Type DateFormat -Name $NotificationDateFormat }
        if ($PSBoundParameters.ContainsKey('NotificationEmailAddress')) { $Data['notification_email_addresses'] = [string[]]$NotificationEmailAddress }
        if ($PSBoundParameters.ContainsKey('CleanBillEmailAddress'))    { $Data['clean_bill_email_addresses']   = [string[]]$CleanBillEmailAddress }
        if ($PSBoundParameters.ContainsKey('CleanBillEmailReplyTo'))    { $Data['clean_bill_email_reply_to']    = $CleanBillEmailReplyTo }

        if ($PSCmdlet.ShouldProcess("OrganizationId [ $OrganizationId ]", 'Set organization notification preferences')) {

            Invoke-DarkWebIDRequest -Method PUT -ResourceURI "/services/v2/organization/notification/$OrganizationId" -Data $Data | ForEach-Object {
                if ($_.PSObject.Properties['data']) { $_.data } else { $_ }
            }

        }

    }

    end {}

}
