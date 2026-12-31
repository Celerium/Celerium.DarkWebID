---
document type: cmdlet
external help file: Celerium.DarkWebID-Help.xml
grand_parent: Users
HelpUri: https://celerium.github.io/Celerium.DarkWebID/site/Users/Get-DarkWebIDOrganizationUser.html
Locale: en-US
Module Name: Celerium.DarkWebID
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DarkWebIDOrganizationUser
---

# Get-DarkWebIDOrganizationUser

## SYNOPSIS

Gets the users of an organization

## SYNTAX

### __AllParameterSets

```
Get-DarkWebIDOrganizationUser [-OrganizationId] <int> [[-Page] <int>] [[-Limit] <int>] [-AllResults]
 [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-DWIOrganizationUser

## DESCRIPTION

The Get-DarkWebIDOrganizationUser cmdlet invokes the GET method of the
/services/v2/organization/{organization_id}/user endpoint

Returns a paginated list of the users of the organization, ordered by user id

The users are returned without the data wrapper, use -Raw to return the page responses as is

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DarkWebIDOrganizationUser -OrganizationId 123
```

Returns the first page of users of the organization with the id 123

### EXAMPLE 2

```powershell
Get-DarkWebIDOrganization | Get-DarkWebIDOrganizationUser -AllResults
```

Returns every user of every organization of the first page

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
  Position: 2
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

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

### -Page

Defines the page of results to return, the first page is 1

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

### System.Int32

## OUTPUTS

## NOTES

Endpoint : GET /services/v2/organization/{organization_id}/user


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DarkWebID/site/Users/Get-DarkWebIDOrganizationUser.html)
