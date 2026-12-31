---
document type: cmdlet
external help file: Celerium.DarkWebID-Help.xml
grand_parent: Internal
HelpUri: https://celerium.github.io/Celerium.DarkWebID/site/Internal/ConvertTo-DarkWebIDValue.html
Locale: en-US
Module Name: Celerium.DarkWebID
parent: GET
PlatyPS schema version: 2024-05-01
title: ConvertTo-DarkWebIDValue
---

# ConvertTo-DarkWebIDValue

## SYNOPSIS

Converts a name to the integer value that the Dark Web ID API uses

## SYNTAX

### __AllParameterSets

```
ConvertTo-DarkWebIDValue [-Type] <string> [-Name] <string> [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - ConvertTo-DWIValue

## DESCRIPTION

The ConvertTo-DarkWebIDValue cmdlet converts the name of an option, such as an industry or a
user role, to the integer value that the Dark Web ID API expects

This is an internal function that is used by the public functions, an unknown name throws an
error that lists the valid names

## EXAMPLES

### EXAMPLE 1

```powershell
ConvertTo-DarkWebIDValue -Type Industry -Name 'Legal'
```

Returns 9

### EXAMPLE 2

```powershell
ConvertTo-DarkWebIDValue -Type RecordStatus -Name 'Resolved'
```

Returns 2

## PARAMETERS

### -Name

Defines the name to convert, the name is not case sensitive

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

### -Type

Defines the type of value

Allowed values:
'Industry', 'EmployeeCount', 'NotificationPreference', 'DateFormat', 'UserRole', 'RecordStatus'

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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

N/A


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DarkWebID/site/Internal/ConvertTo-DarkWebIDValue.html)
