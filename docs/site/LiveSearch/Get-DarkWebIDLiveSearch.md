---
document type: cmdlet
external help file: Celerium.DarkWebID-Help.xml
grand_parent: LiveSearch
HelpUri: https://celerium.github.io/Celerium.DarkWebID/site/LiveSearch/Get-DarkWebIDLiveSearch.html
Locale: en-US
Module Name: Celerium.DarkWebID
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DarkWebIDLiveSearch
---

# Get-DarkWebIDLiveSearch

## SYNOPSIS

Searches the live data for an email address or domain

## SYNTAX

### __AllParameterSets

```
Get-DarkWebIDLiveSearch [-Search] <string> [-AllResults] [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-DWILiveSearch

## DESCRIPTION

The Get-DarkWebIDLiveSearch cmdlet invokes the GET method of the /services/livesearch.json endpoint

Returns the compromises that are found for the search value

WARNING: The output can contain leaked passwords & personal data, protect it accordingly &
do not write it to logs or unprotected files

The results are returned without the list wrapper, use -Raw to return the page responses as is

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DarkWebIDLiveSearch -Search 'example.com'
```

Returns the first page of results of the domain example.com

### EXAMPLE 2

```powershell
Get-DarkWebIDLiveSearch -Search 'user@example.com' -AllResults
```

Returns every result of an email address

## PARAMETERS

### -AllResults

Returns the results of every page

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

### -Raw

Returns the page responses of the API as is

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

### -Search

Defines the email address or domain to search for

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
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

## OUTPUTS

## NOTES

Endpoint : GET /services/livesearch.json


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DarkWebID/site/LiveSearch/Get-DarkWebIDLiveSearch.html)
