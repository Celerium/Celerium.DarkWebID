---
document type: cmdlet
external help file: Celerium.DarkWebID-Help.xml
grand_parent: Compromises
HelpUri: https://celerium.github.io/Celerium.DarkWebID/site/Compromises/Set-DarkWebIDCompromise.html
Locale: en-US
Module Name: Celerium.DarkWebID
parent: PUT
PlatyPS schema version: 2024-05-01
title: Set-DarkWebIDCompromise
---

# Set-DarkWebIDCompromise

## SYNOPSIS

Updates the status of a compromise

## SYNTAX

### __AllParameterSets

```
Set-DarkWebIDCompromise [-CompromiseUuid] <string> [-RecordStatus] <string> [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-DWICompromise

## DESCRIPTION

The Set-DarkWebIDCompromise cmdlet invokes the PUT method of the
/services/compromise/{uuid} endpoint

Sets the record status of a compromise & returns the compromise

WARNING: The output can contain leaked passwords & personal data, protect it accordingly

## EXAMPLES

### EXAMPLE 1

```powershell
Set-DarkWebIDCompromise -CompromiseUuid '3f2504e0-4f89-41d3-9a0c-0305e82c3301' -RecordStatus Resolved
```

Marks a compromise as resolved

### EXAMPLE 2

```powershell
Set-DarkWebIDCompromise -CompromiseUuid '3f2504e0-4f89-41d3-9a0c-0305e82c3301' -RecordStatus InProgress -WhatIf
```

Shows what would be updated, nothing is sent to Dark Web ID

## PARAMETERS

### -CompromiseUuid

Defines the uuid of the compromise

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- Uuid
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

### -RecordStatus

Defines the new status of the compromise

Allowed values:
'New', 'InProgress', 'Resolved', 'ThirdPartyTracking', 'SendingToPSA', 'SendingFailed'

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

### System.String

## OUTPUTS

## NOTES

Endpoint : PUT /services/compromise/{uuid}


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DarkWebID/site/Compromises/Set-DarkWebIDCompromise.html)
