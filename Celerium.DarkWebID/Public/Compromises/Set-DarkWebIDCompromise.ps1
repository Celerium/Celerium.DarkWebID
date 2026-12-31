function Set-DarkWebIDCompromise {
<#
    .SYNOPSIS
        Updates the status of a compromise

    .DESCRIPTION
        The Set-DarkWebIDCompromise cmdlet invokes the PUT method of the
        /services/compromise/{uuid} endpoint

        Sets the record status of a compromise & returns the compromise

        WARNING: The output can contain leaked passwords & personal data, protect it accordingly

    .PARAMETER CompromiseUuid
        Defines the uuid of the compromise

    .PARAMETER RecordStatus
        Defines the new status of the compromise

        Allowed values:
        'New', 'InProgress', 'Resolved', 'ThirdPartyTracking', 'SendingToPSA', 'SendingFailed'

    .EXAMPLE
        Set-DarkWebIDCompromise -CompromiseUuid '3f2504e0-4f89-41d3-9a0c-0305e82c3301' -RecordStatus Resolved

        Marks a compromise as resolved

    .EXAMPLE
        Set-DarkWebIDCompromise -CompromiseUuid '3f2504e0-4f89-41d3-9a0c-0305e82c3301' -RecordStatus InProgress -WhatIf

        Shows what would be updated, nothing is sent to Dark Web ID

    .NOTES
        Endpoint : PUT /services/compromise/{uuid}

    .LINK
        https://celerium.github.io/Celerium.DarkWebID/site/Compromises/Set-DarkWebIDCompromise.html
#>

    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    [Alias('Set-DWICompromise')]
    param (
        [Parameter(Mandatory = $true, ValueFromPipelineByPropertyName = $true)]
        [Alias('Uuid')]
        [ValidatePattern('^[0-9A-Za-z]{8}-([0-9A-Za-z]{4}-){3}[0-9A-Za-z]{12}$')]
        [string]$CompromiseUuid,

        [Parameter(Mandatory = $true)]
        [ValidateSet('New', 'InProgress', 'Resolved', 'ThirdPartyTracking', 'SendingToPSA', 'SendingFailed')]
        [string]$RecordStatus
    )

    begin {

        $FunctionName = $MyInvocation.MyCommand.Name

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $Data = [ordered]@{ record_status = ConvertTo-DarkWebIDValue -Type RecordStatus -Name $RecordStatus }

        if ($PSCmdlet.ShouldProcess("CompromiseUuid [ $CompromiseUuid ]", "Set record status [ $RecordStatus ]")) {

            # The update endpoint does not have the .json suffix
            Invoke-DarkWebIDRequest -Method PUT -ResourceURI "/services/compromise/$CompromiseUuid" -Data $Data | ForEach-Object {
                if ($_.PSObject.Properties['data']) { $_.data } else { $_ }
            }

        }

    }

    end {}

}
