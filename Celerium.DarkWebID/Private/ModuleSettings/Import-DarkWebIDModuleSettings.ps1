function Import-DarkWebIDModuleSettings {
<#
    .SYNOPSIS
        Imports the Dark Web ID BaseURI & API configuration information to the current session

    .DESCRIPTION
        The Import-DarkWebIDModuleSettings cmdlet imports the Dark Web ID BaseURI & API configuration
        information stored in the Dark Web ID configuration file to the users current session

        By default the configuration file is stored in the following location:
            $env:USERPROFILE\Celerium.DarkWebID

        The DarkWebID_BASE_URI, DarkWebID_USER_NAME, & DarkWebID_API_KEY environment variables
        are also supported and take precedence over the values stored in the configuration file.
        DarkWebID_API_KEY is the Dark Web ID specific password of the user

        When no base URI is configured the Dark Web ID server is used:
            https://secure.darkwebid.com

    .PARAMETER ConfigPath
        Define the location of the Dark Web ID configuration file

        By default the configuration file is stored in the following location:
            $env:USERPROFILE\Celerium.DarkWebID

    .PARAMETER ConfigFile
        Define the name of the Dark Web ID configuration file

        By default the configuration file is named:
            config.psd1

    .EXAMPLE
        Import-DarkWebIDModuleSettings

        Validates that the configuration file created with the Export-DarkWebIDModuleSettings cmdlet exists
        then imports the stored data into the current users session

        The default location of the Dark Web ID configuration file is:
            $env:USERPROFILE\Celerium.DarkWebID\config.psd1

    .EXAMPLE
        Import-DarkWebIDModuleSettings -ConfigPath C:\Celerium.DarkWebID -ConfigFile MyConfig.psd1

        Validates that the configuration file created with the Export-DarkWebIDModuleSettings cmdlet exists
        then imports the stored data into the current users session

        The location of the Dark Web ID configuration file in this example is:
            C:\Celerium.DarkWebID\MyConfig.psd1

    .NOTES
        N/A

    .LINK
        https://celerium.github.io/Celerium.DarkWebID/site/Internal/Import-DarkWebIDModuleSettings.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Set')]
    [Alias('Import-DWIModuleSettings')]
    Param (
        [Parameter()]
        [string]$ConfigPath = $(Join-Path -Path $Home -ChildPath $(if ($IsWindows -or $PSEdition -eq 'Desktop') {"Celerium.DarkWebID"}else{".Celerium.DarkWebID"}) ),

        [Parameter()]
        [string]$ConfigFile = 'config.psd1'
    )

    begin {

        $ConfigFullPath = Join-Path -Path $ConfigPath -ChildPath $ConfigFile

        $ModuleVersion = if ($MyInvocation.MyCommand.Module.Version) { $MyInvocation.MyCommand.Module.Version.ToString() } else { '1.0.0' }

        switch ($PSVersionTable.PSEdition){
            'Core'      { $UserAgent = "Celerium.DarkWebID/$ModuleVersion - PowerShell/$($PSVersionTable.PSVersion) ($($PSVersionTable.Platform) $($PSVersionTable.OS))" }
            'Desktop'   { $UserAgent = "Celerium.DarkWebID/$ModuleVersion - WindowsPowerShell/$($PSVersionTable.PSVersion) ($($PSVersionTable.BuildVersion))" }
            default     { $UserAgent = "Celerium.DarkWebID/$ModuleVersion - PowerShell/$($PSVersionTable.PSVersion)" }
        }

    }

    process {

        Set-Variable -Name 'DarkWebIDModuleUserAgent' -Value $UserAgent -Scope Global -Force

        if (Test-Path -Path $ConfigFullPath) {

            try {
                $TempConfig = Import-PowerShellDataFile -Path $ConfigFullPath -ErrorAction Stop

                if ($TempConfig.DarkWebIDModuleBaseUri) {
                    Set-Variable -Name 'DarkWebIDModuleBaseUri' -Value $TempConfig.DarkWebIDModuleBaseUri -Option ReadOnly -Scope Global -Force
                }

                if ($TempConfig.DarkWebIDModuleApiSecretKey -and $TempConfig.DarkWebIDModuleUserName) {
                    $SecretKey = ConvertTo-SecureString $TempConfig.DarkWebIDModuleApiSecretKey
                    Set-Variable -Name 'DarkWebIDModuleUserName'      -Value "$($TempConfig.DarkWebIDModuleUserName)" -Option ReadOnly -Scope Global -Force
                    Set-Variable -Name 'DarkWebIDModuleApiSecretKey'  -Value $SecretKey -Option ReadOnly -Scope Global -Force
                }

                Write-Verbose "Celerium.DarkWebID Module configuration loaded successfully from [ $ConfigFullPath ]"
            }
            catch {
                Write-Warning "The Celerium.DarkWebID Module configuration at [ $ConfigFullPath ] could not be loaded - [ $($_.Exception.Message) ]"
            }
            finally {
                Remove-Variable -Name 'TempConfig' -ErrorAction SilentlyContinue
            }

        }
        else {
            Write-Verbose "No configuration file found at [ $ConfigFullPath ] run Add-DarkWebIDAPIKey to get started"
        }

        # Environment variables take precedence & are the recommended method for CI\CD, Linux, & macOS
        if ($env:DarkWebID_BASE_URI) {
            try { Add-DarkWebIDBaseURI -BaseURI $env:DarkWebID_BASE_URI }
            catch { Write-Warning "The DarkWebID_BASE_URI environment variable is not valid - [ $($_.Exception.Message) ]" }
        }

        # The Dark Web ID server is used when nothing else is configured
        if (-not (Get-Variable -Name 'DarkWebIDModuleBaseUri' -Scope Global -ErrorAction SilentlyContinue)) {
            Add-DarkWebIDBaseURI
        }

        if ($env:DarkWebID_USER_NAME -and $env:DarkWebID_API_KEY) {
            try { Add-DarkWebIDAPIKey -UserName $env:DarkWebID_USER_NAME -ApiKey $env:DarkWebID_API_KEY }
            catch { Write-Warning "The DarkWebID_USER_NAME environment variable is not valid - [ $($_.Exception.Message) ]" }
        }

    }

    end {}

}
