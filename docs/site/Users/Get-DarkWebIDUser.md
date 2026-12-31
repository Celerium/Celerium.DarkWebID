---
document type: cmdlet
external help file: Celerium.DarkWebID-Help.xml
grand_parent: Users
HelpUri: https://celerium.github.io/Celerium.DarkWebID/site/Users/Get-DarkWebIDUser.html
Locale: en-US
Module Name: Celerium.DarkWebID
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DarkWebIDUser
---

# Get-DarkWebIDUser

## SYNOPSIS

Gets the users of the account

## SYNTAX

### Index (Default)

```
Get-DarkWebIDUser [-Sort <string>] [-Direction <string>] [-Page <int>] [-Limit <int>] [-AllResults]
 [-Raw] [<CommonParameters>]
```

### Get

```
Get-DarkWebIDUser -UserUuid <string> [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-DWIUser

## DESCRIPTION

The Get-DarkWebIDUser cmdlet invokes the GET method of the
/services/user.json & /services/user/{uuid}.json endpoints

Returns the users of the whole account, use Get-DarkWebIDOrganizationUser to get the users of
one organization.
These are version 1 endpoints

The users are returned without the list wrapper, use -Raw to return the page responses as is

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DarkWebIDUser -Sort last_name
```

Returns the first page of users sorted by their last name

### EXAMPLE 2

```powershell
Get-DarkWebIDUser -UserUuid '3f2504e0-4f89-41d3-9a0c-0305e82c3301'
```

Returns one user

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
'first_name', 'last_name', 'phone_number', 'country_code', 'notification_preferences', 'mail', 'client_type'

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

### -UserUuid

Defines the uuid of the user to return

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

Endpoint : GET /services/user.json
Endpoint : GET /services/user/{uuid}.json


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DarkWebID/site/Users/Get-DarkWebIDUser.html)
