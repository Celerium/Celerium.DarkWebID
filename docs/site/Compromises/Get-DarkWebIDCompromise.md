---
document type: cmdlet
external help file: Celerium.DarkWebID-Help.xml
grand_parent: Compromises
HelpUri: https://celerium.github.io/Celerium.DarkWebID/site/Compromises/Get-DarkWebIDCompromise.html
Locale: en-US
Module Name: Celerium.DarkWebID
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DarkWebIDCompromise
---

# Get-DarkWebIDCompromise

## SYNOPSIS

Gets the compromises of the user

## SYNTAX

### Index (Default)

```
Get-DarkWebIDCompromise [-SearchRecordUuid <string[]>] [-OrganizationUuid <string[]>]
 [-BeginDate <datetime>] [-EndDate <datetime>] [-Sort <string>] [-Direction <string>] [-Page <int>]
 [-Limit <int>] [-AllResults] [-Raw] [<CommonParameters>]
```

### Get

```
Get-DarkWebIDCompromise -CompromiseUuid <string> [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-DWICompromise

## DESCRIPTION

The Get-DarkWebIDCompromise cmdlet invokes the GET method of the
/services/compromise.json & /services/compromise/{uuid}.json endpoints

WARNING: The output can contain leaked passwords & personal data, protect it accordingly &
do not write it to logs or unprotected files

The unix timestamps occurred & detected are also returned as the UTC dates
OccurredUtc & DetectedUtc, use -Raw to return the responses as is

The compromises are returned without the list wrapper

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DarkWebIDCompromise -BeginDate (Get-Date).AddDays(-30)
```

Returns the first page of compromises that were imported in the last 30 days

### EXAMPLE 2

```powershell
Get-DarkWebIDCompromise -OrganizationUuid '3f2504e0-4f89-41d3-9a0c-0305e82c3301' -Sort detected -Direction DESC -AllResults
```

Returns every compromise of an organization, the last detected first

### EXAMPLE 3

```powershell
Get-DarkWebIDCompromise -CompromiseUuid '3f2504e0-4f89-41d3-9a0c-0305e82c3301'
```

Returns one compromise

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

### -BeginDate

Defines the begin of the filter on the imported date, the date is sent as entered

```yaml
Type: System.DateTime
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

### -CompromiseUuid

Defines the uuid of the compromise to return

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

### -EndDate

Defines the end of the filter on the imported date, the date is sent as entered

```yaml
Type: System.DateTime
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

Defines the uuids of the organizations by which to filter the compromises

```yaml
Type: System.String[]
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

### -SearchRecordUuid

Defines the uuids of the search feeds by which to filter the compromises

```yaml
Type: System.String[]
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

### -Sort

Defines the property to sort the results by

Allowed values:
'occurred', 'detected', 'record_type', 'source', 'origin', 'record_status', 'compromise',
'password_criteria', 'search_value', 'uuid'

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

Endpoint : GET /services/compromise.json
Endpoint : GET /services/compromise/{uuid}.json


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DarkWebID/site/Compromises/Get-DarkWebIDCompromise.html)
