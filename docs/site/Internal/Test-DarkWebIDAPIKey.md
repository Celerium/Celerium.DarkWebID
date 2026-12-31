---
document type: cmdlet
external help file: Celerium.DarkWebID-Help.xml
grand_parent: Internal
HelpUri: https://celerium.github.io/Celerium.DarkWebID/site/Internal/Test-DarkWebIDAPIKey.html
Locale: en-US
Module Name: Celerium.DarkWebID
parent: GET
PlatyPS schema version: 2024-05-01
title: Test-DarkWebIDAPIKey
---

# Test-DarkWebIDAPIKey

## SYNOPSIS

Test the Dark Web ID user name & password

## SYNTAX

### Test (Default)

```
Test-DarkWebIDAPIKey [[-BaseURI] <string>] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Test-DWIAPIKey

## DESCRIPTION

The Test-DarkWebIDAPIKey cmdlet tests the base URI & credentials that
are defined by the Add-DarkWebIDBaseURI & Add-DarkWebIDAPIKey cmdlets

Helpful when needing to validate general functionality or when using
RMM deployment tools

The test makes a single GET request to the /services/v2/organization endpoint

A StatusCode of 0 means that no response was received from the server

## EXAMPLES

### EXAMPLE 1

```powershell
Test-DarkWebIDAPIKey
```

Tests the base URI & credentials that are defined by the
Add-DarkWebIDBaseURI & Add-DarkWebIDAPIKey cmdlets

### EXAMPLE 2

```powershell
Test-DarkWebIDAPIKey -BaseURI https://secure.darkwebid.com
```

Tests the credentials that were defined by the Add-DarkWebIDAPIKey cmdlet

The full test uri in this example is:
    https://secure.darkwebid.com/services/v2/organization?limit=1

## PARAMETERS

### -BaseURI

Define the base URI for the Dark Web ID API connection

By default the value used is the one defined by the
Add-DarkWebIDBaseURI function

```yaml
Type: System.String
DefaultValue: $DarkWebIDModuleBaseUri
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

- [](https://celerium.github.io/Celerium.DarkWebID/site/Internal/Test-DarkWebIDAPIKey.html)
