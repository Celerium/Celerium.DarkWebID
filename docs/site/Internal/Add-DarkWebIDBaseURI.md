---
document type: cmdlet
external help file: Celerium.DarkWebID-Help.xml
grand_parent: Internal
HelpUri: https://celerium.github.io/Celerium.DarkWebID/site/Internal/Add-DarkWebIDBaseURI.html
Locale: en-US
Module Name: Celerium.DarkWebID
parent: PUT
PlatyPS schema version: 2024-05-01
title: Add-DarkWebIDBaseURI
---

# Add-DarkWebIDBaseURI

## SYNOPSIS

Sets the base URI for the Dark Web ID API connection

## SYNTAX

### CustomUri (Default)

```
Add-DarkWebIDBaseURI [[-BaseURI] <string>] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Add-DWIBaseURI
  - Set-DarkWebIDBaseURI
  - Set-DWIBaseURI

## DESCRIPTION

The Add-DarkWebIDBaseURI cmdlet sets the base URI which is used
to construct the full URI for all API calls

The endpoint paths such as /services/v2/organization are added by each function

By default the Dark Web ID server is used:
    https://secure.darkwebid.com

## EXAMPLES

### EXAMPLE 1

```powershell
Add-DarkWebIDBaseURI
```

The base URI will use https://secure.darkwebid.com

### EXAMPLE 2

```powershell
Add-DarkWebIDBaseURI -BaseURI 'https://secure.darkwebid.com/'
```

The base URI will use https://secure.darkwebid.com

### EXAMPLE 3

```powershell
'https://secure.darkwebid.com' | Add-DarkWebIDBaseURI
```

The base URI is passed in from the pipeline

## PARAMETERS

### -BaseURI

Sets the base URI for the Dark Web ID API connection

The base URI must be an absolute https url, a trailing slash is removed

Default value: https://secure.darkwebid.com

```yaml
Type: System.String
DefaultValue: https://secure.darkwebid.com
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: false
  ValueFromPipeline: true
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

- [](https://celerium.github.io/Celerium.DarkWebID/site/Internal/Add-DarkWebIDBaseURI.html)
