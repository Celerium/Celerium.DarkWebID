---
document type: cmdlet
external help file: Celerium.DarkWebID-Help.xml
grand_parent: Monitors
HelpUri: https://celerium.github.io/Celerium.DarkWebID/site/Monitors/New-DarkWebIDMonitorDomain.html
Locale: en-US
Module Name: Celerium.DarkWebID
parent: POST
PlatyPS schema version: 2024-05-01
title: New-DarkWebIDMonitorDomain
---

# New-DarkWebIDMonitorDomain

## SYNOPSIS

Adds a domain monitor to an organization

## SYNTAX

### __AllParameterSets

```
New-DarkWebIDMonitorDomain [-OrganizationId] <int> [-Domain] <string> [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - New-DWIMonitorDomain

## DESCRIPTION

The New-DarkWebIDMonitorDomain cmdlet invokes the POST method of the
/services/v2/monitor/{organization_id}/domain endpoint

Starts the monitoring of a domain for the organization & returns the domain monitor

## EXAMPLES

### EXAMPLE 1

```powershell
New-DarkWebIDMonitorDomain -OrganizationId 123 -Domain 'example.com'
```

Starts monitoring example.com for the organization with the id 123

### EXAMPLE 2

```powershell
New-DarkWebIDMonitorDomain -OrganizationId 123 -Domain 'example.com' -WhatIf
```

Shows what would be added, nothing is sent to Dark Web ID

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

### -Domain

Defines the fully qualified domain name without protocol or path, such as example.com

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

Endpoint : POST /services/v2/monitor/{organization_id}/domain


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DarkWebID/site/Monitors/New-DarkWebIDMonitorDomain.html)
