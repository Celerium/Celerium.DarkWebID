---
document type: cmdlet
external help file: Celerium.DarkWebID-Help.xml
grand_parent: Internal
HelpUri: https://celerium.github.io/Celerium.DarkWebID/site/Internal/Add-DarkWebIDAPIKey.html
Locale: en-US
Module Name: Celerium.DarkWebID
parent: PUT
PlatyPS schema version: 2024-05-01
title: Add-DarkWebIDAPIKey
---

# Add-DarkWebIDAPIKey

## SYNOPSIS

Sets your user name & password used to authenticate API calls

## SYNTAX

### AsPlainText (Default)

```
Add-DarkWebIDAPIKey -UserName <string> [-ApiKey <string>] [<CommonParameters>]
```

### AsSecureString

```
Add-DarkWebIDAPIKey -UserName <string> -ApiKeySecureString <securestring> [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Add-DWIAPIKey
  - Set-DarkWebIDAPIKey
  - Set-DWIAPIKey

## DESCRIPTION

The Add-DarkWebIDAPIKey cmdlet sets the user name & password which are used to
authenticate API calls made to Dark Web ID

Dark Web ID authenticates a call with HTTP Basic authentication.
The user name is the email
address of the user & the password is the Dark Web ID specific password of that user

The user also needs "Permit access to web services" enabled & the public IP address of the
computer that makes the calls must be on the IP whitelist of the user

Dark Web ID locks a user for several hours after a few failed logins (429 Too Many Requests)

The password is stored in memory as a SecureString

## EXAMPLES

### EXAMPLE 1

```powershell
Add-DarkWebIDAPIKey -UserName 'user@example.com'
```

Prompts to enter in the password which will be stored as a SecureString

### EXAMPLE 2

```powershell
Add-DarkWebIDAPIKey -UserName 'user@example.com' -ApiKey 'secret-password-1234'
```

Converts the string to a SecureString and stores it in the global variable

### EXAMPLE 3

```powershell
'secret-password-1234' | Add-DarkWebIDAPIKey -UserName 'user@example.com'
```

The password is passed in from the pipeline

### EXAMPLE 4

```powershell
Add-DarkWebIDAPIKey -UserName 'user@example.com' -ApiKeySecureString (Read-Host -AsSecureString)
```

Stores an existing SecureString object

## PARAMETERS

### -ApiKey

Plain text password, the alias of the parameter is Password

If not defined the cmdlet will prompt you to enter the password which
will be stored as a SecureString

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- Password
ParameterSets:
- Name: AsPlainText
  Position: Named
  IsRequired: false
  ValueFromPipeline: true
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ApiKeySecureString

Input a SecureString object containing the password

```yaml
Type: System.Security.SecureString
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: AsSecureString
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -UserName

Defines the Dark Web ID user name (email address), it can not contain a colon

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

### System.String

## OUTPUTS

## NOTES

N/A


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DarkWebID/site/Internal/Add-DarkWebIDAPIKey.html)
