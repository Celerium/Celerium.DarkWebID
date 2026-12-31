---
document type: cmdlet
external help file: Celerium.DarkWebID-Help.xml
grand_parent: Internal
HelpUri: https://celerium.github.io/Celerium.DarkWebID/site/Internal/Export-DarkWebIDModuleSettings.html
Locale: en-US
Module Name: Celerium.DarkWebID
parent: PUT
PlatyPS schema version: 2024-05-01
title: Export-DarkWebIDModuleSettings
---

# Export-DarkWebIDModuleSettings

## SYNOPSIS

Exports the Dark Web ID BaseURI & API configuration information to file

## SYNTAX

### Set (Default)

```
Export-DarkWebIDModuleSettings [[-ConfigPath] <string>] [[-ConfigFile] <string>]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Export-DWIModuleSettings

## DESCRIPTION

The Export-DarkWebIDModuleSettings cmdlet exports the Dark Web ID BaseURI, user name, & password
configuration information to file

Making use of PowerShell's System.Security.SecureString type, exporting module settings encrypts your password
in a format that can only be unencrypted with the your Windows account as this encryption is tied to your user principal
This means that you cannot copy your configuration file to another computer or user account and expect it to work

On Linux & macOS the SecureString is NOT encrypted, it is recommended to use the DarkWebID_BASE_URI,
DarkWebID_USER_NAME, & DarkWebID_API_KEY environment variables or a secret store instead

## EXAMPLES

### EXAMPLE 1

```powershell
Export-DarkWebIDModuleSettings
```

Validates that the BaseURI, user name, & password are set then exports their values
to the current user's Dark Web ID configuration file located at:
    $env:USERPROFILE\Celerium.DarkWebID\config.psd1

### EXAMPLE 2

```powershell
Export-DarkWebIDModuleSettings -ConfigPath C:\Celerium.DarkWebID -ConfigFile MyConfig.psd1
```

Validates that the BaseURI, user name, & password are set then exports their values
to the current user's Dark Web ID configuration file located at:
    C:\Celerium.DarkWebID\MyConfig.psd1

## PARAMETERS

### -ConfigFile

Define the name of the Dark Web ID configuration file

By default the configuration file is named:
    config.psd1

```yaml
Type: System.String
DefaultValue: config.psd1
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 1
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ConfigPath

Define the location to store the Dark Web ID configuration file

By default the configuration file is stored in the following location:
    $env:USERPROFILE\Celerium.DarkWebID

```yaml
Type: System.String
DefaultValue: $(Join-Path -Path $Home -ChildPath $(if ($IsWindows -or $PSEdition -eq 'Desktop') {"Celerium.DarkWebID"}else{".Celerium.DarkWebID"}) )
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: false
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

## OUTPUTS

## NOTES

N/A


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DarkWebID/site/Internal/Export-DarkWebIDModuleSettings.html)
