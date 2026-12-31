---
document type: cmdlet
external help file: Celerium.DarkWebID-Help.xml
grand_parent: Internal
HelpUri: https://celerium.github.io/Celerium.DarkWebID/site/Internal/Get-DarkWebIDAPIKey.html
Locale: en-US
Module Name: Celerium.DarkWebID
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DarkWebIDAPIKey
---

# Get-DarkWebIDAPIKey

## SYNOPSIS

Gets the Dark Web ID password or user name

## SYNTAX

### Index (Default)

```
Get-DarkWebIDAPIKey [-AsPlainText] [-UserName] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-DWIAPIKey

## DESCRIPTION

The Get-DarkWebIDAPIKey cmdlet gets the Dark Web ID password (or user name)
from the global variables

By default the password is returned as a SecureString

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DarkWebIDAPIKey
```

Gets the password and returns it as a SecureString

### EXAMPLE 2

```powershell
Get-DarkWebIDAPIKey -AsPlainText
```

Gets the password and returns it as plain text

### EXAMPLE 3

```powershell
Get-DarkWebIDAPIKey -UserName
```

Returns the user name that is stored with Add-DarkWebIDAPIKey

## PARAMETERS

### -AsPlainText

Decrypt and return the password in plain text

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

### -UserName

Returns the user name instead of the password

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

- [](https://celerium.github.io/Celerium.DarkWebID/site/Internal/Get-DarkWebIDAPIKey.html)
