---
document type: cmdlet
external help file: Celerium.DarkWebID-Help.xml
grand_parent: Organizations
HelpUri: https://celerium.github.io/Celerium.DarkWebID/site/Organizations/Get-DarkWebIDOrganizationReportingPreference.html
Locale: en-US
Module Name: Celerium.DarkWebID
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DarkWebIDOrganizationReportingPreference
---

# Get-DarkWebIDOrganizationReportingPreference

## SYNOPSIS

Gets the report content preferences of an organization

## SYNTAX

### __AllParameterSets

```
Get-DarkWebIDOrganizationReportingPreference [-OrganizationId] <int> [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-DWIOrganizationReportingPreference

## DESCRIPTION

The Get-DarkWebIDOrganizationReportingPreference cmdlet invokes the GET method of the
/services/v2/organization/reporting-preferences/{organization_id} endpoint

Returns the date format & the pages that are included in the reports of the organization

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DarkWebIDOrganizationReportingPreference -OrganizationId 123
```

Returns the report content preferences of the organization with the id 123

### EXAMPLE 2

```powershell
Get-DarkWebIDOrganization | Get-DarkWebIDOrganizationReportingPreference
```

Returns the report content preferences of every organization of the first page

## PARAMETERS

### -OrganizationId

Defines the id of the organization

```yaml
Type: System.Int32
DefaultValue: 0
SupportsWildcards: false
Aliases:
- organization_id
- id
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: true
  ValueFromPipeline: true
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Raw

Returns the response of the API as is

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

### System.Int32

## OUTPUTS

## NOTES

Endpoint : GET /services/v2/organization/reporting-preferences/{organization_id}


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DarkWebID/site/Organizations/Get-DarkWebIDOrganizationReportingPreference.html)
