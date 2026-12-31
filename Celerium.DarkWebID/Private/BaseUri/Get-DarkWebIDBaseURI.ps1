function Get-DarkWebIDBaseURI {
<#
    .SYNOPSIS
        Shows the Dark Web ID base URI

    .DESCRIPTION
        The Get-DarkWebIDBaseURI cmdlet shows the Dark Web ID base URI from
        the global variable

    .EXAMPLE
        Get-DarkWebIDBaseURI

        Shows the Dark Web ID base URI value defined in the global variable

    .NOTES
        N/A

    .LINK
        https://celerium.github.io/Celerium.DarkWebID/site/Internal/Get-DarkWebIDBaseURI.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Index')]
    [Alias('Get-DWIBaseURI')]
    Param ()

    begin {}

    process {

        if ([bool]$DarkWebIDModuleBaseUri) { $DarkWebIDModuleBaseUri }
        else { Write-Warning "The Dark Web ID base URI is not set. Run Add-DarkWebIDBaseURI to set the base URI." }

    }

    end {}

}
