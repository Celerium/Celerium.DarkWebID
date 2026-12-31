---
document type: cmdlet
external help file: Celerium.DarkWebID-Help.xml
grand_parent: Monitors
HelpUri: https://celerium.github.io/Celerium.DarkWebID/site/Monitors/Remove-DarkWebIDMonitorDomain.html
Locale: en-US
Module Name: Celerium.DarkWebID
parent: DELETE
PlatyPS schema version: 2024-05-01
title: Remove-DarkWebIDMonitorDomain
---

# Remove-DarkWebIDMonitorDomain

## SYNOPSIS

Removes a domain monitor from an organization

## SYNTAX

### __AllParameterSets

```
Remove-DarkWebIDMonitorDomain [-OrganizationId] <int> [-DomainId] <string> [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Remove-DWIMonitorDomain

## DESCRIPTION

The Remove-DarkWebIDMonitorDomain cmdlet invokes the DELETE method of the
/services/v2/monitor/{organization_id}/domain/{domain_id} endpoint

Stops the monitoring of the domain.
All compromises that are related to the domain are also
removed from the compromise list

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-DarkWebIDMonitorDomain -OrganizationId 123 -DomainId '65b37f148ef6d2aa8d03a712'
```

Asks for confirmation & then removes the domain monitor & its compromises

### EXAMPLE 2

```powershell
Get-DarkWebIDMonitorDomain -OrganizationId 123 | Where-Object { $_.value -eq 'example.com' } | Remove-DarkWebIDMonitorDomain -WhatIf
```

Shows which domain monitor would be removed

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

### -DomainId

Defines the id of the domain monitor (24 hexadecimal characters)

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- id
ParameterSets:
- Name: (All)
  Position: 1
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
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

### System.String

## OUTPUTS

## NOTES

Endpoint : DELETE /services/v2/monitor/{organization_id}/domain/{domain_id}


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DarkWebID/site/Monitors/Remove-DarkWebIDMonitorDomain.html)
