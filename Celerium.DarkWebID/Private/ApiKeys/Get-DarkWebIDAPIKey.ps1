function Get-DarkWebIDAPIKey {
<#
    .SYNOPSIS
        Gets the Dark Web ID password or user name

    .DESCRIPTION
        The Get-DarkWebIDAPIKey cmdlet gets the Dark Web ID password (or user name)
        from the global variables

        By default the password is returned as a SecureString

    .PARAMETER AsPlainText
        Decrypt and return the password in plain text

    .PARAMETER UserName
        Returns the user name instead of the password

    .EXAMPLE
        Get-DarkWebIDAPIKey

        Gets the password and returns it as a SecureString

    .EXAMPLE
        Get-DarkWebIDAPIKey -AsPlainText

        Gets the password and returns it as plain text

    .EXAMPLE
        Get-DarkWebIDAPIKey -UserName

        Returns the user name that is stored with Add-DarkWebIDAPIKey

    .NOTES
        N/A

    .LINK
        https://celerium.github.io/Celerium.DarkWebID/site/Internal/Get-DarkWebIDAPIKey.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Index')]
    [Alias('Get-DWIAPIKey')]
    Param (
        [Parameter(Mandatory = $false)]
        [switch]$AsPlainText,

        [Parameter(Mandatory = $false)]
        [switch]$UserName
    )

    begin {}

    process {

        try {

            if ($DarkWebIDModuleApiSecretKey) {

                if ($UserName) { return $DarkWebIDModuleUserName }

                if ($AsPlainText) {
                    $BSTR = [System.Runtime.InteropServices.Marshal]::SecureStringToBSTR($DarkWebIDModuleApiSecretKey)
                    [System.Runtime.InteropServices.Marshal]::PtrToStringBSTR($BSTR)
                }
                else { $DarkWebIDModuleApiSecretKey }

            }
            else { Write-Warning "The Dark Web ID password is not set. Run Add-DarkWebIDAPIKey to set the user name & password" }

        }
        catch {
            Write-Error $_
        }
        finally {
            if ($BSTR) { [System.Runtime.InteropServices.Marshal]::ZeroFreeBSTR($BSTR) }
        }

    }

    end {}

}
