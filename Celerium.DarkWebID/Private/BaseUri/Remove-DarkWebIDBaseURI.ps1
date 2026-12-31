function Remove-DarkWebIDBaseURI {
<#
    .SYNOPSIS
        Removes the Dark Web ID base URI global variable

    .DESCRIPTION
        The Remove-DarkWebIDBaseURI cmdlet removes the Dark Web ID base URI from
        the global variable

    .EXAMPLE
        Remove-DarkWebIDBaseURI

        Removes the Dark Web ID base URI value from the global variable

    .NOTES
        N/A

    .LINK
        https://celerium.github.io/Celerium.DarkWebID/site/Internal/Remove-DarkWebIDBaseURI.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Destroy', SupportsShouldProcess, ConfirmImpact = 'None')]
    [Alias('Remove-DWIBaseURI')]
    Param ()

    begin {}

    process {

        switch ([bool]$DarkWebIDModuleBaseUri) {

            $true   {
                if ($PSCmdlet.ShouldProcess('DarkWebIDModuleBaseUri')) {
                    Remove-Variable -Name 'DarkWebIDModuleBaseUri' -Scope Global -Force
                }
            }
            $false  { Write-Warning "The Dark Web ID base URI variable is not set. Nothing to remove" }

        }

    }

    end {}

}
