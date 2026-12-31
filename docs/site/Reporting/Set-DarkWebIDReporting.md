---
document type: cmdlet
external help file: Celerium.DarkWebID-Help.xml
grand_parent: Reporting
HelpUri: https://celerium.github.io/Celerium.DarkWebID/site/Reporting/Set-DarkWebIDReporting.html
Locale: en-US
Module Name: Celerium.DarkWebID
parent: PUT
PlatyPS schema version: 2024-05-01
title: Set-DarkWebIDReporting
---

# Set-DarkWebIDReporting

## SYNOPSIS

Replaces the automated report delivery configuration of an organization

## SYNTAX

### __AllParameterSets

```
Set-DarkWebIDReporting [-OrganizationId] <int> [-Recipient] <string[]> [-Subject] <string>
 [-Body] <string> [-Monthly] <bool> [-Quarterly] <bool> [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-DWIReporting

## DESCRIPTION

The Set-DarkWebIDReporting cmdlet invokes the PUT method of the
/services/v2/reporting/{organization_id} endpoint

This is a full replacement of the report delivery configuration, every value has to be defined

The subject & the body support template tags such as [report_type], [start_date],
[end_date], & [link] that are resolved when the report is sent

## EXAMPLES

### EXAMPLE 1

```powershell
Set-DarkWebIDReporting -OrganizationId 123 -Recipient 'user@example.com' -Subject 'Your [report_type] report' -Body 'Your report is ready: [link]' -Monthly $true -Quarterly $false
```

Sends the monthly report to user@example.com

### EXAMPLE 2

```powershell
Set-DarkWebIDReporting -OrganizationId 123 -Recipient 'user@example.com' -Subject 'Report' -Body 'Ready: [link]' -Monthly $false -Quarterly $true -WhatIf
```

Shows what would be changed, nothing is sent to Dark Web ID

## PARAMETERS

### -Body

Defines the body of the email as plain text, the function encodes it as base64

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

### -Monthly

Defines if the monthly report is sent

```yaml
Type: System.Boolean
DefaultValue: False
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 4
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

### -Quarterly

Defines if the quarterly report is sent

```yaml
Type: System.Boolean
DefaultValue: False
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 5
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Recipient

Defines the email addresses that receive the reports

```yaml
Type: System.String[]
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

### -Subject

Defines the subject of the email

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

Endpoint : PUT /services/v2/reporting/{organization_id}


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DarkWebID/site/Reporting/Set-DarkWebIDReporting.html)
