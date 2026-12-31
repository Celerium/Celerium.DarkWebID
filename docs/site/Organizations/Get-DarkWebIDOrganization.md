---
document type: cmdlet
external help file: Celerium.DarkWebID-Help.xml
grand_parent: Organizations
HelpUri: https://celerium.github.io/Celerium.DarkWebID/site/Organizations/Get-DarkWebIDOrganization.html
Locale: en-US
Module Name: Celerium.DarkWebID
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DarkWebIDOrganization
---

# Get-DarkWebIDOrganization

## SYNOPSIS

Gets the organizations that are directly managed by the user

## SYNTAX

### __AllParameterSets

```
Get-DarkWebIDOrganization [[-Page] <int>] [[-Limit] <int>] [-AllResults] [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-DWIOrganization

## DESCRIPTION

The Get-DarkWebIDOrganization cmdlet invokes the GET method of the /services/v2/organization endpoint

Returns a paginated, alphabetically sorted list of the organizations that are directly managed
by the API user.
The id of an organization is used by the other v2 functions

The organizations are returned without the data wrapper, use -Raw to return the page responses as is

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DarkWebIDOrganization
```

Returns the first page of organizations

### EXAMPLE 2

```powershell
Get-DarkWebIDOrganization -AllResults
```

Returns every organization

### EXAMPLE 3

```powershell
Get-DarkWebIDOrganization -Page 2 -Limit 25 -Raw
```

Returns the response of the second page with 25 organizations per page

## PARAMETERS

### -AllResults

Returns the results of every page, 200 results are requested per page unless -Limit is defined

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

### -Limit

Defines the number of results of a page (1 - 200)

The API returns 100 results by default

```yaml
Type: System.Int32
DefaultValue: 0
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

### -Page

Defines the page of results to return, the first page is 1

```yaml
Type: System.Int32
DefaultValue: 0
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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

Endpoint : GET /services/v2/organization


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DarkWebID/site/Organizations/Get-DarkWebIDOrganization.html)
