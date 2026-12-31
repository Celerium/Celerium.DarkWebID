function Set-DarkWebIDUserPreference {
<#
    .SYNOPSIS
        Sets the notification preference & date format of a user

    .DESCRIPTION
        The Set-DarkWebIDUserPreference cmdlet invokes the PUT method of the
        /services/v2/user/{user_id}/preferences endpoint

        Sets the notification frequency & the date format of a user & returns the preferences.
        Only organization users are supported

    .PARAMETER UserId
        Defines the id of the user

    .PARAMETER NotificationPreference
        Defines how often notifications are sent

        Allowed values:
        'Never', 'Monthly', 'DailyAndMonthly'

    .PARAMETER DateFormat
        Defines the date format of the user

        Allowed values:
        'M/D/Y', 'D-M-Y'

    .EXAMPLE
        Set-DarkWebIDUserPreference -UserId 123 -NotificationPreference Monthly -DateFormat 'D-M-Y'

        Sends the user with the id 123 a monthly notification

    .EXAMPLE
        Set-DarkWebIDUserPreference -UserId 123 -NotificationPreference Never -DateFormat 'M/D/Y' -WhatIf

        Shows what would be changed, nothing is sent to Dark Web ID

    .NOTES
        Endpoint : PUT /services/v2/user/{user_id}/preferences

    .LINK
        https://celerium.github.io/Celerium.DarkWebID/site/Users/Set-DarkWebIDUserPreference.html
#>

    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    [Alias('Set-DWIUserPreference')]
    param (
        [Parameter(Mandatory = $true, ValueFromPipelineByPropertyName = $true)]
        [Alias('user_id')]
        [ValidateRange(1, [int]::MaxValue)]
        [int]$UserId,

        [Parameter(Mandatory = $true)]
        [ValidateSet('Never', 'Monthly', 'DailyAndMonthly')]
        [string]$NotificationPreference,

        [Parameter(Mandatory = $true)]
        [ValidateSet('M/D/Y', 'D-M-Y')]
        [string]$DateFormat
    )

    begin {

        $FunctionName = $MyInvocation.MyCommand.Name

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $Data = [ordered]@{
            notification_preference = ConvertTo-DarkWebIDValue -Type NotificationPreference -Name $NotificationPreference
            date_format             = ConvertTo-DarkWebIDValue -Type DateFormat -Name $DateFormat
        }

        if ($PSCmdlet.ShouldProcess("UserId [ $UserId ]", 'Set user preferences')) {

            Invoke-DarkWebIDRequest -Method PUT -ResourceURI "/services/v2/user/$UserId/preferences" -Data $Data | ForEach-Object {
                if ($_.PSObject.Properties['data']) { $_.data } else { $_ }
            }

        }

    }

    end {}

}
