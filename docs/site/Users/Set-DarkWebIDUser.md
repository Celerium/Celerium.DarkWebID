---
document type: cmdlet
external help file: Celerium.DarkWebID-Help.xml
grand_parent: Users
HelpUri: https://celerium.github.io/Celerium.DarkWebID/site/Users/Set-DarkWebIDUser.html
Locale: en-US
Module Name: Celerium.DarkWebID
parent: PATCH
PlatyPS schema version: 2024-05-01
title: Set-DarkWebIDUser
---

# Set-DarkWebIDUser

## SYNOPSIS

Updates a user

## SYNTAX

### __AllParameterSets

```
Set-DarkWebIDUser [-UserId] <int> [[-FirstName] <string>] [[-LastName] <string>] [[-Role] <string>]
 [[-Status] <bool>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-DWIUser

## DESCRIPTION

The Set-DarkWebIDUser cmdlet invokes the PATCH method of the /services/v2/user/{user_id} endpoint

Updates only the defined fields of a user of a direct child organization & returns the user,
at least one field must be defined.
Only organization users are supported

## EXAMPLES

### EXAMPLE 1

```powershell
Set-DarkWebIDUser -UserId 123 -Role Privileged
```

Makes the user with the id 123 a privileged user

### EXAMPLE 2

```powershell
Set-DarkWebIDUser -UserId 123 -Status $false -WhatIf
```

Shows what would be updated, nothing is sent to Dark Web ID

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
  IsRequired: false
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
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Role

Defines the role of the user

Allowed values:
'Standard', 'Privileged'

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 3
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Status

Defines the status of the user

```yaml
Type: System.Boolean
DefaultValue: False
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

### -UserId

Defines the id of the user to update

```yaml
Type: System.Int32
DefaultValue: 0
SupportsWildcards: false
Aliases:
- user_id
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

Endpoint : PATCH /services/v2/user/{user_id}


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DarkWebID/site/Users/Set-DarkWebIDUser.html)
