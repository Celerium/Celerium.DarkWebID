---
document type: cmdlet
external help file: Celerium.DarkWebID-Help.xml
grand_parent: Organizations
HelpUri: https://celerium.github.io/Celerium.DarkWebID/site/Organizations/Get-DarkWebIDOrganizationNotification.html
Locale: en-US
Module Name: Celerium.DarkWebID
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DarkWebIDOrganizationNotification
---

# Get-DarkWebIDOrganizationNotification

## SYNOPSIS

Gets the notification preferences of an organization

## SYNTAX

### __AllParameterSets

```
Get-DarkWebIDOrganizationNotification [-OrganizationId] <int> [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-DWIOrganizationNotification

## DESCRIPTION

The Get-DarkWebIDOrganizationNotification cmdlet invokes the GET method of the
/services/v2/organization/notification/{organization_id} endpoint

Returns the notification preference, the date format, the notification email addresses, & the
Clean Bill of Health settings of the organization

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DarkWebIDOrganizationNotification -OrganizationId 123
```

Returns the notification preferences of the organization with the id 123

### EXAMPLE 2

```powershell
Get-DarkWebIDOrganization | Get-DarkWebIDOrganizationNotification
```

Returns the notification preferences of every organization of the first page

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

Endpoint : GET /services/v2/organization/notification/{organization_id}


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DarkWebID/site/Organizations/Get-DarkWebIDOrganizationNotification.html)
