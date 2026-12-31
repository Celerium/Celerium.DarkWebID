function Remove-DarkWebIDAPIKey {
<#
    .SYNOPSIS
        Removes the user name & password from the global variables

    .DESCRIPTION
        The Remove-DarkWebIDAPIKey cmdlet removes the user name & password
        from the global variables

    .EXAMPLE
        Remove-DarkWebIDAPIKey

        Removes the user name & password from the global variables

    .NOTES
        N/A

    .LINK
        https://celerium.github.io/Celerium.DarkWebID/site/Internal/Remove-DarkWebIDAPIKey.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Destroy', SupportsShouldProcess, ConfirmImpact = 'None')]
    [Alias('Remove-DWIAPIKey')]
    Param ()

    begin {}

    process {

        if ([bool]$DarkWebIDModuleApiSecretKey) {
            if ($PSCmdlet.ShouldProcess('DarkWebIDModuleApiSecretKey')) {
                Remove-Variable -Name 'DarkWebIDModuleApiSecretKey' -Scope Global -Force
                Remove-Variable -Name 'DarkWebIDModuleUserName' -Scope Global -Force -ErrorAction SilentlyContinue
            }
        }
        else { Write-Warning "The Dark Web ID password is not set. Nothing to remove" }

    }

    end {}

}
