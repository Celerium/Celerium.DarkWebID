function Remove-DarkWebIDUser {
<#
    .SYNOPSIS
        Permanently removes a user

    .DESCRIPTION
        The Remove-DarkWebIDUser cmdlet invokes the DELETE method of the /services/v2/user/{user_id} endpoint

        The user is permanently removed from a direct child organization, this can not be undone

        The API returns 204 even when the user is not found or is outside of the scope of the caller,
        so no error does not prove that something was deleted. Only organization users are supported

        The id must be defined with the parameter, it is never taken from the pipeline so that an
        object of another type can never select what is deleted

    .PARAMETER UserId
        Defines the id of the user to remove

    .EXAMPLE
        Remove-DarkWebIDUser -UserId 123

        Asks for confirmation & then removes the user with the id 123

    .EXAMPLE
        Remove-DarkWebIDUser -UserId 123 -WhatIf

        Shows what would be removed, nothing is sent to Dark Web ID

    .NOTES
        Endpoint : DELETE /services/v2/user/{user_id}

    .LINK
        https://celerium.github.io/Celerium.DarkWebID/site/Users/Remove-DarkWebIDUser.html
#>

    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    [Alias('Remove-DWIUser')]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateRange(1, [int]::MaxValue)]
        [int]$UserId
    )

    begin {

        $FunctionName = $MyInvocation.MyCommand.Name

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        if ($PSCmdlet.ShouldProcess("UserId [ $UserId ]", 'Remove user')) {
            Invoke-DarkWebIDRequest -Method DELETE -ResourceURI "/services/v2/user/$UserId"
        }

    }

    end {}

}
