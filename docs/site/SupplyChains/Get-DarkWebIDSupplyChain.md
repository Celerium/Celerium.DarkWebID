---
document type: cmdlet
external help file: Celerium.DarkWebID-Help.xml
grand_parent: SupplyChains
HelpUri: https://celerium.github.io/Celerium.DarkWebID/site/SupplyChains/Get-DarkWebIDSupplyChain.html
Locale: en-US
Module Name: Celerium.DarkWebID
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DarkWebIDSupplyChain
---

# Get-DarkWebIDSupplyChain

## SYNOPSIS

Gets the supply chain companies of the user

## SYNTAX

### Index (Default)

```
Get-DarkWebIDSupplyChain [-Sort <string>] [-Direction <string>] [-Page <int>] [-Limit <int>]
 [-AllResults] [-Raw] [<CommonParameters>]
```

### Get

```
Get-DarkWebIDSupplyChain -SupplyChainUuid <string> [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-DWISupplyChain

## DESCRIPTION

The Get-DarkWebIDSupplyChain cmdlet invokes the GET method of the
/services/supplychain.json & /services/supplychain/{uuid}.json endpoints

Returns the supply chain companies of the user with their compromise count & monitored feeds

The companies are returned without the list wrapper, use -Raw to return the page responses as is

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DarkWebIDSupplyChain
```

Returns the first page of supply chain companies

### EXAMPLE 2

```powershell
Get-DarkWebIDSupplyChain -SupplyChainUuid '3f2504e0-4f89-41d3-9a0c-0305e82c3301'
```

Returns one supply chain company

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
'field_ip_addresses', 'field_email_domains', 'field_industry', 'field_supply_org_type',
'field_compromise_count', 'title', 'uuid'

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

### -SupplyChainUuid

Defines the uuid of the supply chain company to return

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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

### System.String

## OUTPUTS

## NOTES

Endpoint : GET /services/supplychain.json
Endpoint : GET /services/supplychain/{uuid}.json


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DarkWebID/site/SupplyChains/Get-DarkWebIDSupplyChain.html)
