---
document type: cmdlet
external help file: Celerium.DarkWebID-Help.xml
grand_parent: Organizations
HelpUri: https://celerium.github.io/Celerium.DarkWebID/site/Organizations/New-DarkWebIDOrganization.html
Locale: en-US
Module Name: Celerium.DarkWebID
parent: POST
PlatyPS schema version: 2024-05-01
title: New-DarkWebIDOrganization
---

# New-DarkWebIDOrganization

## SYNOPSIS

Creates a new organization

## SYNTAX

### __AllParameterSets

```
New-DarkWebIDOrganization [-Title] <string> [-Industry] <string> [-EmployeeCount] <string>
 [[-SupplyChain] <bool>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - New-DWIOrganization

## DESCRIPTION

The New-DarkWebIDOrganization cmdlet invokes the POST method of the /services/v2/organization endpoint

Provisions a new organization & returns it

Only the supply chain subscription can be set through the API & only when the subscription
access of the caller permits it.
Since November 5, 2026 the BullPhish ID subscription flags are
ignored by the API & are therefore not offered by this function

## EXAMPLES

### EXAMPLE 1

```powershell
New-DarkWebIDOrganization -Title 'Contoso' -Industry 'Legal' -EmployeeCount '11-50'
```

Creates the organization Contoso

### EXAMPLE 2

```powershell
New-DarkWebIDOrganization -Title 'Contoso' -Industry 'Legal' -EmployeeCount '11-50' -SupplyChain $true -WhatIf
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

### -EmployeeCount

Defines the number of employees of the organization

Allowed values:
'1-10', '11-50', '51-100', '101-250', '251+'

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

### -Industry

Defines the industry of the organization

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

### -SupplyChain

Defines if the supply chain subscription is enabled

```yaml
Type: System.Boolean
DefaultValue: False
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

### -Title

Defines the name of the organization (Max: 128)

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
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

## OUTPUTS

## NOTES

Endpoint : POST /services/v2/organization


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DarkWebID/site/Organizations/New-DarkWebIDOrganization.html)
