function Add-DarkWebIDAPIKey {
<#
    .SYNOPSIS
        Sets your user name & password used to authenticate API calls

    .DESCRIPTION
        The Add-DarkWebIDAPIKey cmdlet sets the user name & password which are used to
        authenticate API calls made to Dark Web ID

        Dark Web ID authenticates a call with HTTP Basic authentication. The user name is the email
        address of the user & the password is the Dark Web ID specific password of that user

        The user also needs "Permit access to web services" enabled & the public IP address of the
        computer that makes the calls must be on the IP whitelist of the user

        Dark Web ID locks a user for several hours after a few failed logins (429 Too Many Requests)

        The password is stored in memory as a SecureString

    .PARAMETER UserName
        Defines the Dark Web ID user name (email address), it can not contain a colon

    .PARAMETER ApiKey
        Plain text password, the alias of the parameter is Password

        If not defined the cmdlet will prompt you to enter the password which
        will be stored as a SecureString

    .PARAMETER ApiKeySecureString
        Input a SecureString object containing the password

    .EXAMPLE
        Add-DarkWebIDAPIKey -UserName 'user@example.com'

        Prompts to enter in the password which will be stored as a SecureString

    .EXAMPLE
        Add-DarkWebIDAPIKey -UserName 'user@example.com' -ApiKey 'secret-password-1234'

        Converts the string to a SecureString and stores it in the global variable

    .EXAMPLE
        'secret-password-1234' | Add-DarkWebIDAPIKey -UserName 'user@example.com'

        The password is passed in from the pipeline

    .EXAMPLE
        Add-DarkWebIDAPIKey -UserName 'user@example.com' -ApiKeySecureString (Read-Host -AsSecureString)

        Stores an existing SecureString object

    .NOTES
        N/A

    .LINK
        https://celerium.github.io/Celerium.DarkWebID/site/Internal/Add-DarkWebIDAPIKey.html
#>

    [CmdletBinding(DefaultParameterSetName = 'AsPlainText')]
    [Alias('Set-DarkWebIDAPIKey', 'Add-DWIAPIKey', 'Set-DWIAPIKey')]
    Param (
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [ValidatePattern('^[^:]+$')]
        [string]$UserName,

        [Parameter(Mandatory = $false, ValueFromPipeline = $true, ParameterSetName = 'AsPlainText')]
        [Alias('Password')]
        [AllowEmptyString()]
        [string]$ApiKey,

        [Parameter(Mandatory = $true, ParameterSetName = 'AsSecureString')]
        [ValidateNotNullOrEmpty()]
        [securestring]$ApiKeySecureString
    )

    begin {}

    process {

        switch ($PSCmdlet.ParameterSetName) {

            'AsPlainText'       {
                if ($ApiKey) {
                    $SecureString = ConvertTo-SecureString $ApiKey -AsPlainText -Force
                }
                else {
                    $SecureString = Read-Host -Prompt 'Please enter your Dark Web ID password' -AsSecureString
                }
            }

            'AsSecureString'    { $SecureString = $ApiKeySecureString }

        }

        Set-Variable -Name 'DarkWebIDModuleUserName'      -Value $UserName     -Option ReadOnly -Scope Global -Force
        Set-Variable -Name 'DarkWebIDModuleApiSecretKey'  -Value $SecureString -Option ReadOnly -Scope Global -Force

    }

    end {}

}
