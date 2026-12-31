function Set-DarkWebIDReporting {
<#
    .SYNOPSIS
        Replaces the automated report delivery configuration of an organization

    .DESCRIPTION
        The Set-DarkWebIDReporting cmdlet invokes the PUT method of the
        /services/v2/reporting/{organization_id} endpoint

        This is a full replacement of the report delivery configuration, every value has to be defined

        The subject & the body support template tags such as [report_type], [start_date],
        [end_date], & [link] that are resolved when the report is sent

    .PARAMETER OrganizationId
        Defines the id of the organization

    .PARAMETER Recipient
        Defines the email addresses that receive the reports

    .PARAMETER Subject
        Defines the subject of the email

    .PARAMETER Body
        Defines the body of the email as plain text, the function encodes it as base64

    .PARAMETER Monthly
        Defines if the monthly report is sent

    .PARAMETER Quarterly
        Defines if the quarterly report is sent

    .EXAMPLE
        Set-DarkWebIDReporting -OrganizationId 123 -Recipient 'user@example.com' -Subject 'Your [report_type] report' -Body 'Your report is ready: [link]' -Monthly $true -Quarterly $false

        Sends the monthly report to user@example.com

    .EXAMPLE
        Set-DarkWebIDReporting -OrganizationId 123 -Recipient 'user@example.com' -Subject 'Report' -Body 'Ready: [link]' -Monthly $false -Quarterly $true -WhatIf

        Shows what would be changed, nothing is sent to Dark Web ID

    .NOTES
        Endpoint : PUT /services/v2/reporting/{organization_id}

    .LINK
        https://celerium.github.io/Celerium.DarkWebID/site/Reporting/Set-DarkWebIDReporting.html
#>

    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    [Alias('Set-DWIReporting')]
    param (
        [Parameter(Mandatory = $true, ValueFromPipelineByPropertyName = $true)]
        [Alias('organization_id')]
        [ValidateRange(1, [int]::MaxValue)]
        [int]$OrganizationId,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string[]]$Recipient,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Subject,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Body,

        [Parameter(Mandatory = $true)]
        [bool]$Monthly,

        [Parameter(Mandatory = $true)]
        [bool]$Quarterly
    )

    begin {

        $FunctionName = $MyInvocation.MyCommand.Name

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $Data = [ordered]@{
            recipients  = [string[]]$Recipient
            subject     = $Subject
            body        = [System.Convert]::ToBase64String([System.Text.Encoding]::UTF8.GetBytes($Body))
            monthly     = $Monthly
            quarterly   = $Quarterly
        }

        if ($PSCmdlet.ShouldProcess("OrganizationId [ $OrganizationId ]", 'Set report delivery configuration')) {

            Invoke-DarkWebIDRequest -Method PUT -ResourceURI "/services/v2/reporting/$OrganizationId" -Data $Data | ForEach-Object {
                if ($_.PSObject.Properties['data']) { $_.data } else { $_ }
            }

        }

    }

    end {}

}
