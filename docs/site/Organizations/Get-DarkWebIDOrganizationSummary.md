---
document type: cmdlet
external help file: Celerium.DarkWebID-Help.xml
grand_parent: Organizations
HelpUri: https://celerium.github.io/Celerium.DarkWebID/site/Organizations/Get-DarkWebIDOrganizationSummary.html
Locale: en-US
Module Name: Celerium.DarkWebID
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DarkWebIDOrganizationSummary
---

# Get-DarkWebIDOrganizationSummary

## SYNOPSIS

Gets the monitoring summary of organizations

## SYNTAX

### Index (Default)

```
Get-DarkWebIDOrganizationSummary [-Sort <string>] [-Direction <string>] [-Page <int>] [-Limit <int>]
 [-AllResults] [-Raw] [<CommonParameters>]
```

### Get

```
Get-DarkWebIDOrganizationSummary -OrganizationUuid <string> [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-DWIOrganizationSummary

## DESCRIPTION

The Get-DarkWebIDOrganizationSummary cmdlet invokes the GET method of the
/services/organization.json & /services/organization/{uuid}.json endpoints

Returns the compromise count & the monitored domains, email addresses, & IP addresses of the
organizations of the user.
These are version 1 endpoints that identify an organization with a uuid

The organizations are returned without the list wrapper, use -Raw to return the page responses as is

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DarkWebIDOrganizationSummary -Sort compromise_count -Direction DESC
```

Returns the first page of organizations with the most compromises first

### EXAMPLE 2

```powershell
Get-DarkWebIDOrganization | Get-DarkWebIDOrganizationSummary
```

Returns the summary of every organization of the first page

## PARAMETERS

### -AllResults

Returns the results of every page, 200 results are requested per page unless -Limit is defined

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: False
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: Index
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Direction

Defines the direction of the sort, it has no effect unless -Sort is defined

Allowed values:
'ASC', 'DESC'

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: Index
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

The API returns 200 results by default

```yaml
Type: System.Int32
DefaultValue: 0
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: Index
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -OrganizationUuid

Defines the uuid of the organization to return

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- Uuid
ParameterSets:
- Name: Get
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Page

Defines the page of results to return, the first page is 0

The API returns 404 (Not Found) for a page past the last one

```yaml
Type: System.Int32
DefaultValue: 0
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: Index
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

Returns the responses of the API as is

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

### -Sort

Defines the property to sort the results by

Allowed values:
'industry', 'compromise_count', 'title', 'uuid'

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: Index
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

### System.String

## OUTPUTS

## NOTES

Endpoint : GET /services/organization.json
Endpoint : GET /services/organization/{uuid}.json


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DarkWebID/site/Organizations/Get-DarkWebIDOrganizationSummary.html)
