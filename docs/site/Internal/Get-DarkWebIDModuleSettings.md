---
document type: cmdlet
external help file: Celerium.DarkWebID-Help.xml
grand_parent: Internal
HelpUri: https://celerium.github.io/Celerium.DarkWebID/site/Internal/Get-DarkWebIDModuleSettings.html
Locale: en-US
Module Name: Celerium.DarkWebID
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DarkWebIDModuleSettings
---

# Get-DarkWebIDModuleSettings

## SYNOPSIS

Gets the saved Dark Web ID configuration settings

## SYNTAX

### Index (Default)

```
Get-DarkWebIDModuleSettings [[-ConfigPath] <string>] [[-ConfigFile] <string>] [-OpenConfigFile]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-DWIModuleSettings

## DESCRIPTION

The Get-DarkWebIDModuleSettings cmdlet gets the saved Dark Web ID configuration settings
from the local system

By default the configuration file is stored in the following location:
    $env:USERPROFILE\Celerium.DarkWebID

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DarkWebIDModuleSettings
```

Gets the contents of the configuration file that was created with the
Export-DarkWebIDModuleSettings

The default location of the Dark Web ID configuration file is:
    $env:USERPROFILE\Celerium.DarkWebID\config.psd1

### EXAMPLE 2

```powershell
Get-DarkWebIDModuleSettings -ConfigPath C:\Celerium.DarkWebID -ConfigFile MyConfig.psd1 -OpenConfigFile
```

Opens the configuration file from the defined location in the default editor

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

### -OpenConfigFile

Opens the Dark Web ID configuration file

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: False
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: Named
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

- [](https://celerium.github.io/Celerium.DarkWebID/site/Internal/Get-DarkWebIDModuleSettings.html)
