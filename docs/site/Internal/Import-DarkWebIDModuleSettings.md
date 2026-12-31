---
document type: cmdlet
external help file: Celerium.DarkWebID-Help.xml
grand_parent: Internal
HelpUri: https://celerium.github.io/Celerium.DarkWebID/site/Internal/Import-DarkWebIDModuleSettings.html
Locale: en-US
Module Name: Celerium.DarkWebID
parent: GET
PlatyPS schema version: 2024-05-01
title: Import-DarkWebIDModuleSettings
---

# Import-DarkWebIDModuleSettings

## SYNOPSIS

Imports the Dark Web ID BaseURI & API configuration information to the current session

## SYNTAX

### Set (Default)

```
Import-DarkWebIDModuleSettings [[-ConfigPath] <string>] [[-ConfigFile] <string>]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Import-DWIModuleSettings

## DESCRIPTION

The Import-DarkWebIDModuleSettings cmdlet imports the Dark Web ID BaseURI & API configuration
information stored in the Dark Web ID configuration file to the users current session

By default the configuration file is stored in the following location:
    $env:USERPROFILE\Celerium.DarkWebID

The DarkWebID_BASE_URI, DarkWebID_USER_NAME, & DarkWebID_API_KEY environment variables
are also supported and take precedence over the values stored in the configuration file.
DarkWebID_API_KEY is the Dark Web ID specific password of the user

When no base URI is configured the Dark Web ID server is used:
    https://secure.darkwebid.com

## EXAMPLES

### EXAMPLE 1

```powershell
Import-DarkWebIDModuleSettings
```

Validates that the configuration file created with the Export-DarkWebIDModuleSettings cmdlet exists
then imports the stored data into the current users session

The default location of the Dark Web ID configuration file is:
    $env:USERPROFILE\Celerium.DarkWebID\config.psd1

### EXAMPLE 2

```powershell
Import-DarkWebIDModuleSettings -ConfigPath C:\Celerium.DarkWebID -ConfigFile MyConfig.psd1
```

Validates that the configuration file created with the Export-DarkWebIDModuleSettings cmdlet exists
then imports the stored data into the current users session

The location of the Dark Web ID configuration file in this example is:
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

Define the location of the Dark Web ID configuration file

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

- [](https://celerium.github.io/Celerium.DarkWebID/site/Internal/Import-DarkWebIDModuleSettings.html)
