---
document type: cmdlet
external help file: Celerium.DarkWebID-Help.xml
grand_parent: Users
HelpUri: https://celerium.github.io/Celerium.DarkWebID/site/Users/Get-DarkWebIDUserPreference.html
Locale: en-US
Module Name: Celerium.DarkWebID
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DarkWebIDUserPreference
---

# Get-DarkWebIDUserPreference

## SYNOPSIS

Gets the notification preference & date format of a user

## SYNTAX

### __AllParameterSets

```
Get-DarkWebIDUserPreference [-UserId] <int> [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-DWIUserPreference

## DESCRIPTION

The Get-DarkWebIDUserPreference cmdlet invokes the GET method of the
/services/v2/user/{user_id}/preferences endpoint

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DarkWebIDUserPreference -UserId 123
```

Returns the preferences of the user with the id 123

### EXAMPLE 2

```powershell
Get-DarkWebIDOrganizationUser -OrganizationId 123 | Get-DarkWebIDUserPreference
```

Returns the preferences of the users of an organization

## PARAMETERS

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

### -UserId

Defines the id of the user

```yaml
Type: System.Int32
DefaultValue: 0
SupportsWildcards: false
Aliases:
- user_id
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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

### System.Int32

## OUTPUTS

## NOTES

Endpoint : GET /services/v2/user/{user_id}/preferences


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DarkWebID/site/Users/Get-DarkWebIDUserPreference.html)
