---
document type: cmdlet
external help file: Celerium.DarkWebID-Help.xml
grand_parent: Organizations
HelpUri: https://celerium.github.io/Celerium.DarkWebID/site/Organizations/Set-DarkWebIDOrganizationNotification.html
Locale: en-US
Module Name: Celerium.DarkWebID
parent: PUT
PlatyPS schema version: 2024-05-01
title: Set-DarkWebIDOrganizationNotification
---

# Set-DarkWebIDOrganizationNotification

## SYNOPSIS

Replaces the notification preferences of an organization

## SYNTAX

### __AllParameterSets

```
Set-DarkWebIDOrganizationNotification [-OrganizationId] <int> [-NotificationPreference] <string>
 [-CleanBillEmail] <bool> [[-NotificationDateFormat] <string>]
 [[-NotificationEmailAddress] <string[]>] [[-CleanBillEmailAddress] <string[]>]
 [[-CleanBillEmailReplyTo] <string>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-DWIOrganizationNotification

## DESCRIPTION

The Set-DarkWebIDOrganizationNotification cmdlet invokes the PUT method of the
/services/v2/organization/notification/{organization_id} endpoint

This is a full replacement of the notification preferences, anything that is not defined is
not sent & therefore not kept

The following rules of the API are checked before a request is made:
    NotificationDateFormat is required when the NotificationPreference is Monthly or
    DailyAndMonthly, or when CleanBillEmail is true
    NotificationEmailAddress is required when the NotificationPreference is Monthly or DailyAndMonthly
    CleanBillEmailAddress is required when CleanBillEmail is true

## EXAMPLES

### EXAMPLE 1

```powershell
Set-DarkWebIDOrganizationNotification -OrganizationId 123 -NotificationPreference Never -CleanBillEmail $false
```

Disables every notification of the organization

### EXAMPLE 2

```powershell
Set-DarkWebIDOrganizationNotification -OrganizationId 123 -NotificationPreference Monthly -CleanBillEmail $false -NotificationDateFormat 'M/D/Y' -NotificationEmailAddress 'user@example.com'
```

Sends a monthly notification to user@example.com

## PARAMETERS

### -CleanBillEmail

Defines if Clean Bill of Health emails are sent

```yaml
Type: System.Boolean
DefaultValue: False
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

### -CleanBillEmailAddress

Defines the email addresses that receive the Clean Bill of Health emails

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 5
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -CleanBillEmailReplyTo

Defines the reply-to email address of the Clean Bill of Health emails

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 6
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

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

### -NotificationDateFormat

Defines the date format of the notifications

Allowed values:
'M/D/Y', 'D-M-Y'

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

### -NotificationEmailAddress

Defines the email addresses that receive the notifications

```yaml
Type: System.String[]
DefaultValue: ''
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

### -OrganizationId

Defines the id of the organization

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

Endpoint : PUT /services/v2/organization/notification/{organization_id}


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DarkWebID/site/Organizations/Set-DarkWebIDOrganizationNotification.html)
