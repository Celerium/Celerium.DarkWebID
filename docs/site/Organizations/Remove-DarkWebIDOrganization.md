---
document type: cmdlet
external help file: Celerium.DarkWebID-Help.xml
grand_parent: Organizations
HelpUri: https://celerium.github.io/Celerium.DarkWebID/site/Organizations/Remove-DarkWebIDOrganization.html
Locale: en-US
Module Name: Celerium.DarkWebID
parent: DELETE
PlatyPS schema version: 2024-05-01
title: Remove-DarkWebIDOrganization
---

# Remove-DarkWebIDOrganization

## SYNOPSIS

Permanently deletes an organization

## SYNTAX

### __AllParameterSets

```
Remove-DarkWebIDOrganization [-OrganizationId] <int> [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Remove-DWIOrganization

## DESCRIPTION

The Remove-DarkWebIDOrganization cmdlet invokes the DELETE method of the
/services/v2/organization/{organization_id} endpoint

The organization is permanently deleted, this can not be undone

The API returns 204 even when the organization does not exist or is outside of the scope of
the caller, so no error does not prove that something was deleted

The id must be defined with the parameter, it is never taken from the pipeline so that an
object of another type can never select what is deleted

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-DarkWebIDOrganization -OrganizationId 123
```

Asks for confirmation & then deletes the organization with the id 123

### EXAMPLE 2

```powershell
Remove-DarkWebIDOrganization -OrganizationId 123 -WhatIf
```

Shows what would be deleted, nothing is sent to Dark Web ID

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

### -OrganizationId

Defines the id of the organization to delete

```yaml
Type: System.Int32
DefaultValue: 0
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

Endpoint : DELETE /services/v2/organization/{organization_id}


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DarkWebID/site/Organizations/Remove-DarkWebIDOrganization.html)
