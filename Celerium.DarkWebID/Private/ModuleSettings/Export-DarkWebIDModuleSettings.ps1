function Export-DarkWebIDModuleSettings {
<#
    .SYNOPSIS
        Exports the Dark Web ID BaseURI & API configuration information to file

    .DESCRIPTION
        The Export-DarkWebIDModuleSettings cmdlet exports the Dark Web ID BaseURI, user name, & password
        configuration information to file

        Making use of PowerShell's System.Security.SecureString type, exporting module settings encrypts your password
        in a format that can only be unencrypted with the your Windows account as this encryption is tied to your user principal
        This means that you cannot copy your configuration file to another computer or user account and expect it to work

        On Linux & macOS the SecureString is NOT encrypted, it is recommended to use the DarkWebID_BASE_URI,
        DarkWebID_USER_NAME, & DarkWebID_API_KEY environment variables or a secret store instead

    .PARAMETER ConfigPath
        Define the location to store the Dark Web ID configuration file

        By default the configuration file is stored in the following location:
            $env:USERPROFILE\Celerium.DarkWebID

    .PARAMETER ConfigFile
        Define the name of the Dark Web ID configuration file

        By default the configuration file is named:
            config.psd1

    .EXAMPLE
        Export-DarkWebIDModuleSettings

        Validates that the BaseURI, user name, & password are set then exports their values
        to the current user's Dark Web ID configuration file located at:
            $env:USERPROFILE\Celerium.DarkWebID\config.psd1

    .EXAMPLE
        Export-DarkWebIDModuleSettings -ConfigPath C:\Celerium.DarkWebID -ConfigFile MyConfig.psd1

        Validates that the BaseURI, user name, & password are set then exports their values
        to the current user's Dark Web ID configuration file located at:
            C:\Celerium.DarkWebID\MyConfig.psd1

    .NOTES
        N/A

    .LINK
        https://celerium.github.io/Celerium.DarkWebID/site/Internal/Export-DarkWebIDModuleSettings.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Set')]
    [Alias('Export-DWIModuleSettings')]
    Param (
        [Parameter()]
        [string]$ConfigPath = $(Join-Path -Path $Home -ChildPath $(if ($IsWindows -or $PSEdition -eq 'Desktop') {"Celerium.DarkWebID"}else{".Celerium.DarkWebID"}) ),

        [Parameter()]
        [string]$ConfigFile = 'config.psd1'
    )

    begin {}

    process {

        if ($IsWindows -or $PSEdition -eq 'Desktop') {
            Write-Verbose "Secrets are stored using the Windows Data Protection API (DPAPI)"
        }
        else {
            Write-Warning "DPAPI provides user context encryption in Windows but NOT in other operating systems like Linux or UNIX. It is recommended to use the DarkWebID_BASE_URI, DarkWebID_USER_NAME, & DarkWebID_API_KEY environment variables or a more secure & cross-platform storage method"
        }

        $ConfigFullPath = Join-Path -Path $ConfigPath -ChildPath $ConfigFile

        $GlobalModuleVariables = @('DarkWebIDModuleBaseUri', 'DarkWebIDModuleUserName', 'DarkWebIDModuleApiSecretKey')

        $MissingVariables = foreach ($GlobalVariable in $GlobalModuleVariables) {
            if (-not (Get-Variable -Name $GlobalVariable -ErrorAction SilentlyContinue)) { $GlobalVariable }
        }

        if ($MissingVariables) {
            throw "Failed to export Dark Web ID Module settings, the required module variables [ $($MissingVariables -join ', ') ] are not set"
        }

        $SecureString = $DarkWebIDModuleApiSecretKey | ConvertFrom-SecureString

        if ($IsWindows -or $PSEdition -eq 'Desktop') {
            New-Item -Path $ConfigPath -ItemType Directory -Force | ForEach-Object { $_.Attributes = $_.Attributes -bor "Hidden" }
        }
        else {
            New-Item -Path $ConfigPath -ItemType Directory -Force > $null
        }

@"
@{
    DarkWebIDModuleBaseUri         = '$($DarkWebIDModuleBaseUri -replace "'","''")'
    DarkWebIDModuleUserName        = '$($DarkWebIDModuleUserName -replace "'","''")'
    DarkWebIDModuleApiSecretKey    = '$SecureString'
}
"@ | Out-File -FilePath $ConfigFullPath -Force -Encoding utf8

    }

    end {}

}
