function Set-DarkWebIDUser {
<#
    .SYNOPSIS
        Updates a user

    .DESCRIPTION
        The Set-DarkWebIDUser cmdlet invokes the PATCH method of the /services/v2/user/{user_id} endpoint

        Updates only the defined fields of a user of a direct child organization & returns the user,
        at least one field must be defined. Only organization users are supported

    .PARAMETER UserId
        Defines the id of the user to update

    .PARAMETER FirstName
        Defines the first name of the user (Max: 191)

    .PARAMETER LastName
        Defines the last name of the user (Max: 191)

    .PARAMETER Role
        Defines the role of the user

        Allowed values:
        'Standard', 'Privileged'

    .PARAMETER Status
        Defines the status of the user

    .EXAMPLE
        Set-DarkWebIDUser -UserId 123 -Role Privileged

        Makes the user with the id 123 a privileged user

    .EXAMPLE
        Set-DarkWebIDUser -UserId 123 -Status $false -WhatIf

        Shows what would be updated, nothing is sent to Dark Web ID

    .NOTES
        Endpoint : PATCH /services/v2/user/{user_id}

    .LINK
        https://celerium.github.io/Celerium.DarkWebID/site/Users/Set-DarkWebIDUser.html
#>

    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    [Alias('Set-DWIUser')]
    param (
        [Parameter(Mandatory = $true, ValueFromPipelineByPropertyName = $true)]
        [Alias('user_id')]
        [ValidateRange(1, [int]::MaxValue)]
        [int]$UserId,

        [Parameter(Mandatory = $false)]
        [ValidateNotNullOrEmpty()]
        [ValidateLength(1, 191)]
        [string]$FirstName,

        [Parameter(Mandatory = $false)]
        [ValidateNotNullOrEmpty()]
        [ValidateLength(1, 191)]
        [string]$LastName,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Standard', 'Privileged')]
        [string]$Role,

        [Parameter(Mandatory = $false)]
        [bool]$Status
    )

    begin {

        $FunctionName = $MyInvocation.MyCommand.Name

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $Data = [ordered]@{}
        if ($PSBoundParameters.ContainsKey('FirstName'))    { $Data['first_name']   = $FirstName }
        if ($PSBoundParameters.ContainsKey('LastName'))     { $Data['last_name']    = $LastName }
        if ($PSBoundParameters.ContainsKey('Role'))         { $Data['roles']        = [int[]]@(ConvertTo-DarkWebIDValue -Type UserRole -Name $Role) }
        if ($PSBoundParameters.ContainsKey('Status'))       { $Data['status']       = $Status }

        if ($Data.Count -eq 0) {
            throw "Nothing to update for the user [ $UserId ], define at least one of [ FirstName, LastName, Role, Status ]"
        }

        if ($PSCmdlet.ShouldProcess("UserId [ $UserId ]", 'Set user')) {

            Invoke-DarkWebIDRequest -Method PATCH -ResourceURI "/services/v2/user/$UserId" -Data $Data | ForEach-Object {
                if ($_.PSObject.Properties['data']) { $_.data } else { $_ }
            }

        }

    }

    end {}

}
