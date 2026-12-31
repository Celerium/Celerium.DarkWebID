function Remove-DarkWebIDModuleSettings {
<#
    .SYNOPSIS
        Removes the stored Dark Web ID configuration folder

    .DESCRIPTION
        The Remove-DarkWebIDModuleSettings cmdlet removes the Dark Web ID folder and its files
        This cmdlet also has the option to remove sensitive Dark Web ID variables as well

        By default configuration files are stored in the following location and will be removed:
            $env:USERPROFILE\Celerium.DarkWebID

    .PARAMETER ConfigPath
        Define the location of the Dark Web ID configuration folder

        By default the configuration folder is located at:
            $env:USERPROFILE\Celerium.DarkWebID

    .PARAMETER AndVariables
        Define if sensitive Dark Web ID variables should be removed as well

        By default the variables are not removed

    .EXAMPLE
        Remove-DarkWebIDModuleSettings

        Checks to see if the default configuration folder exists and removes it if it does

        The default location of the Dark Web ID configuration folder is:
            $env:USERPROFILE\Celerium.DarkWebID

    .EXAMPLE
        Remove-DarkWebIDModuleSettings -ConfigPath C:\Celerium.DarkWebID -AndVariables

        Checks to see if the defined configuration folder exists and removes it if it does
        If sensitive DarkWebID variables exist then they are removed as well

        The location of the Dark Web ID configuration folder in this example is:
            C:\Celerium.DarkWebID

    .NOTES
        N/A

    .LINK
        https://celerium.github.io/Celerium.DarkWebID/site/Internal/Remove-DarkWebIDModuleSettings.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Destroy', SupportsShouldProcess, ConfirmImpact = 'None')]
    [Alias('Remove-DWIModuleSettings')]
    Param (
        [Parameter()]
        [string]$ConfigPath = $(Join-Path -Path $Home -ChildPath $(if ($IsWindows -or $PSEdition -eq 'Desktop') {"Celerium.DarkWebID"}else{".Celerium.DarkWebID"}) ),

        [Parameter()]
        [switch]$AndVariables
    )

    begin {}

    process {

        if (Test-Path -Path $ConfigPath) {

            if ($PSCmdlet.ShouldProcess($ConfigPath, 'Remove the Celerium.DarkWebID configuration folder')) {

                try {
                    Remove-Item -Path $ConfigPath -Recurse -Force -ErrorAction Stop
                }
                catch {
                    Write-Error "The Celerium.DarkWebID configuration folder could not be removed from [ $ConfigPath ]: [ $($_.Exception.Message) ]"
                    return
                }

                if ($AndVariables) {
                    Remove-DarkWebIDAPIKey
                    Remove-DarkWebIDBaseURI
                }

                if (-not (Test-Path -Path $ConfigPath)) {
                    Write-Output "The Celerium.DarkWebID configuration folder has been removed successfully from [ $ConfigPath ]"
                }
                else {
                    Write-Error "The Celerium.DarkWebID configuration folder could not be removed from [ $ConfigPath ]"
                }

            }

        }
        else {
            Write-Warning "No configuration folder found at [ $ConfigPath ]"
        }

    }

    end {}

}
