---
document type: cmdlet
external help file: Celerium.DarkWebID-Help.xml
grand_parent: Organizations
HelpUri: https://celerium.github.io/Celerium.DarkWebID/site/Organizations/Set-DarkWebIDOrganizationReportingPreference.html
Locale: en-US
Module Name: Celerium.DarkWebID
parent: PUT
PlatyPS schema version: 2024-05-01
title: Set-DarkWebIDOrganizationReportingPreference
---

# Set-DarkWebIDOrganizationReportingPreference

## SYNOPSIS

Replaces the report content preferences of an organization

## SYNTAX

### __AllParameterSets

```
Set-DarkWebIDOrganizationReportingPreference [-OrganizationId] <int> [-DateFormat] <string>
 [-ExecutiveSummary] <bool> [-BenchmarkAverages] <bool> [-Monitoring] <bool>
 [-OrganizationalCompromises] <bool> [-Breaches] <bool> [-DarkWebBenefits] <bool> [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-DWIOrganizationReportingPreference

## DESCRIPTION

The Set-DarkWebIDOrganizationReportingPreference cmdlet invokes the PUT method of the
/services/v2/organization/reporting-preferences/{organization_id} endpoint

This is a full replacement of the report content preferences of a direct organization, every
value has to be defined

## EXAMPLES

### EXAMPLE 1

```powershell
Set-DarkWebIDOrganizationReportingPreference -OrganizationId 123 -DateFormat 'M/D/Y' -ExecutiveSummary $true -BenchmarkAverages $false -Monitoring $true -OrganizationalCompromises $true -Breaches $true -DarkWebBenefits $false
```

Replaces the report content preferences of the organization with the id 123

### EXAMPLE 2

```powershell
Set-DarkWebIDOrganizationReportingPreference -OrganizationId 123 -DateFormat 'D-M-Y' -ExecutiveSummary $true -BenchmarkAverages $true -Monitoring $true -OrganizationalCompromises $true -Breaches $true -DarkWebBenefits $true -WhatIf
```

Shows what would be changed, nothing is sent to Dark Web ID

## PARAMETERS

### -BenchmarkAverages

Defines if the Benchmark Averages page is included

```yaml
Type: System.Boolean
DefaultValue: False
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

### -Breaches

Defines if the Breaches page is included

```yaml
Type: System.Boolean
DefaultValue: False
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 6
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

### -DarkWebBenefits

Defines if the Benefits page is included

```yaml
Type: System.Boolean
DefaultValue: False
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 7
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -DateFormat

Defines the date format of the reports

Allowed values:
'M/D/Y', 'D-M-Y'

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

### -ExecutiveSummary

Defines if the Dark Web ID Executive Summary page is included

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

### -Monitoring

Defines if the Monitoring page is included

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

### -OrganizationalCompromises

Defines if the Organizational Compromises page is included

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

Endpoint : PUT /services/v2/organization/reporting-preferences/{organization_id}


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DarkWebID/site/Organizations/Set-DarkWebIDOrganizationReportingPreference.html)
