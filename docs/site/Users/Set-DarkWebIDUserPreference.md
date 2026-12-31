---
document type: cmdlet
external help file: Celerium.DarkWebID-Help.xml
grand_parent: Users
HelpUri: https://celerium.github.io/Celerium.DarkWebID/site/Users/Set-DarkWebIDUserPreference.html
Locale: en-US
Module Name: Celerium.DarkWebID
parent: PUT
PlatyPS schema version: 2024-05-01
title: Set-DarkWebIDUserPreference
---

# Set-DarkWebIDUserPreference

## SYNOPSIS

Sets the notification preference & date format of a user

## SYNTAX

### __AllParameterSets

```
Set-DarkWebIDUserPreference [-UserId] <int> [-NotificationPreference] <string>
 [-DateFormat] <string> [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-DWIUserPreference

## DESCRIPTION

The Set-DarkWebIDUserPreference cmdlet invokes the PUT method of the
/services/v2/user/{user_id}/preferences endpoint

Sets the notification frequency & the date format of a user & returns the preferences.
Only organization users are supported

## EXAMPLES

### EXAMPLE 1

```powershell
Set-DarkWebIDUserPreference -UserId 123 -NotificationPreference Monthly -DateFormat 'D-M-Y'
```

Sends the user with the id 123 a monthly notification

### EXAMPLE 2

```powershell
Set-DarkWebIDUserPreference -UserId 123 -NotificationPreference Never -DateFormat 'M/D/Y' -WhatIf
```

Shows what would be changed, nothing is sent to Dark Web ID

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

### -DateFormat

Defines the date format of the user

Allowed values:
'M/D/Y', 'D-M-Y'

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

### -NotificationPreference

Defines how often notifications are sent

Allowed values:
'Never', 'Monthly', 'DailyAndMonthly'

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

### -UserId

Defines the id of the user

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

Endpoint : PUT /services/v2/user/{user_id}/preferences


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DarkWebID/site/Users/Set-DarkWebIDUserPreference.html)
