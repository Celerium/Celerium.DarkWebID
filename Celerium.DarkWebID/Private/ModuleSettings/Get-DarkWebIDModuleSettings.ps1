function Get-DarkWebIDModuleSettings {
<#
    .SYNOPSIS
        Gets the saved Dark Web ID configuration settings

    .DESCRIPTION
        The Get-DarkWebIDModuleSettings cmdlet gets the saved Dark Web ID configuration settings
        from the local system

        By default the configuration file is stored in the following location:
            $env:USERPROFILE\Celerium.DarkWebID

    .PARAMETER ConfigPath
        Define the location of the Dark Web ID configuration file

        By default the configuration file is stored in the following location:
            $env:USERPROFILE\Celerium.DarkWebID

    .PARAMETER ConfigFile
        Define the name of the Dark Web ID configuration file

        By default the configuration file is named:
            config.psd1

    .PARAMETER OpenConfigFile
        Opens the Dark Web ID configuration file

    .EXAMPLE
        Get-DarkWebIDModuleSettings

        Gets the contents of the configuration file that was created with the
        Export-DarkWebIDModuleSettings

        The default location of the Dark Web ID configuration file is:
            $env:USERPROFILE\Celerium.DarkWebID\config.psd1

    .EXAMPLE
        Get-DarkWebIDModuleSettings -ConfigPath C:\Celerium.DarkWebID -ConfigFile MyConfig.psd1 -OpenConfigFile

        Opens the configuration file from the defined location in the default editor

        The location of the Dark Web ID configuration file in this example is:
            C:\Celerium.DarkWebID\MyConfig.psd1

    .NOTES
        N/A

    .LINK
        https://celerium.github.io/Celerium.DarkWebID/site/Internal/Get-DarkWebIDModuleSettings.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Index')]
    [Alias('Get-DWIModuleSettings')]
    Param (
        [Parameter()]
        [string]$ConfigPath = $(Join-Path -Path $Home -ChildPath $(if ($IsWindows -or $PSEdition -eq 'Desktop') {"Celerium.DarkWebID"}else{".Celerium.DarkWebID"}) ),

        [Parameter()]
        [string]$ConfigFile = 'config.psd1',

        [Parameter()]
        [switch]$OpenConfigFile
    )

    begin {
        $ConfigFullPath = Join-Path -Path $ConfigPath -ChildPath $ConfigFile
    }

    process {

        if (Test-Path -Path $ConfigFullPath) {

            if ($OpenConfigFile) {
                Invoke-Item -Path $ConfigFullPath
            }
            else {
                Import-LocalizedData -BaseDirectory $ConfigPath -FileName $ConfigFile
            }

        }
        else {
            Write-Verbose "No configuration file found at [ $ConfigFullPath ]"
        }

    }

    end {}

}
