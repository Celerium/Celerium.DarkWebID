---
document type: cmdlet
external help file: Celerium.DarkWebID-Help.xml
grand_parent: Users
HelpUri: https://celerium.github.io/Celerium.DarkWebID/site/Users/New-DarkWebIDUser.html
Locale: en-US
Module Name: Celerium.DarkWebID
parent: POST
PlatyPS schema version: 2024-05-01
title: New-DarkWebIDUser
---

# New-DarkWebIDUser

## SYNOPSIS

Creates a new user in an organization

## SYNTAX

### __AllParameterSets

```
New-DarkWebIDUser [-OrganizationId] <int> [-FirstName] <string> [-LastName] <string>
 [-Email] <string> [[-Role] <string>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - New-DWIUser

## DESCRIPTION

The New-DarkWebIDUser cmdlet invokes the POST method of the /services/v2/user endpoint

Provisions a new user in a direct child organization & returns the user

Dark Web ID sends the user a welcome email with an activation link.
The email address & the
organization of a user can not be changed afterwards.
Only organization users are supported

## EXAMPLES

### EXAMPLE 1

```powershell
New-DarkWebIDUser -OrganizationId 123 -FirstName 'John' -LastName 'Doe' -Email 'user@example.com'
```

Creates a standard user in the organization with the id 123, the user receives a welcome email

### EXAMPLE 2

```powershell
New-DarkWebIDUser -OrganizationId 123 -FirstName 'John' -LastName 'Doe' -Email 'user@example.com' -Role Privileged -WhatIf
```

Shows what would be created, nothing is sent to Dark Web ID

## PARAMETERS

### -Confirm

Prompts you for confirmation before running the cmdlet.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cf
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

### -Email

Defines the email address of the user, it must be unique (Max: 191)

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 3
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -FirstName

Defines the first name of the user (Max: 191)

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 1
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -LastName

Defines the last name of the user (Max: 191)

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 2
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -OrganizationId

Defines the id of the organization of the user

```yaml
Type: System.Int32
DefaultValue: 0
SupportsWildcards: false
Aliases:
- organization_id
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Role

Defines the role of the user

Allowed values:
'Standard', 'Privileged'

Default value: Standard

```yaml
Type: System.String
DefaultValue: Standard
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 4
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -WhatIf

Runs the command in a mode that only reports what would happen without performing the actions.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases:
- wi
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

Endpoint : POST /services/v2/user


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DarkWebID/site/Users/New-DarkWebIDUser.html)
