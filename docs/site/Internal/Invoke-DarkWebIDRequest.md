---
document type: cmdlet
external help file: Celerium.DarkWebID-Help.xml
grand_parent: Internal
HelpUri: https://celerium.github.io/Celerium.DarkWebID/site/Internal/Invoke-DarkWebIDRequest.html
Locale: en-US
Module Name: Celerium.DarkWebID
parent: GET
PlatyPS schema version: 2024-05-01
title: Invoke-DarkWebIDRequest
---

# Invoke-DarkWebIDRequest

## SYNOPSIS

Makes an API request to Dark Web ID

## SYNTAX

### __AllParameterSets

```
Invoke-DarkWebIDRequest [[-Method] <string>] [-ResourceURI] <string> [[-UriFilter] <hashtable>]
 [[-Data] <Object>] [[-TimeoutSec] <int>] [-AllResults] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Invoke-DWIRequest

## DESCRIPTION

The Invoke-DarkWebIDRequest cmdlet invokes an API request to the Dark Web ID REST API

This is an internal function that is used by all public functions

API requests are authenticated with HTTP Basic authentication that is built from the
user name & password defined by Add-DarkWebIDAPIKey.
The Authorization header is never
written to the verbose output, error messages, or the debug variable

GET requests are read-only & are retried (at most 3 attempts) when there is no response or
the server answers with 429, 502, 503, or 504.
Any other request is a write request and is never retried

Dark Web ID answers with 429 for several hours after too many failed logins of a user, such a
response is not retried because every attempt is another failed login

A response without content (such as 204 No Content) returns nothing

## EXAMPLES

### EXAMPLE 1

```powershell
Invoke-DarkWebIDRequest -ResourceURI '/services/v2/organization'
```

Returns the first page of organizations of the user that is defined by Add-DarkWebIDAPIKey

### EXAMPLE 2

```powershell
Invoke-DarkWebIDRequest -ResourceURI '/services/compromise.json' -UriFilter @{ limit = 200 } -AllResults
```

Returns every page of compromises

### EXAMPLE 3

```powershell
Invoke-DarkWebIDRequest -Method PATCH -ResourceURI '/services/v2/user/123' -Data @{ status = $false }
```

Disables the user with the ID 123

## PARAMETERS

### -AllResults

Requests every page of a list endpoint & returns every page response as a separate object

Only supported with the GET method

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: False
SupportsWildcards: false
Aliases: []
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

### -Data

Optional object to send as the JSON request body

A string is sent as is and must already be JSON, any other object is converted to JSON

```yaml
Type: System.Object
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

### -Method

Defines the type of API method to use

Allowed values:
'GET', 'POST', 'PUT', 'PATCH', 'DELETE'

```yaml
Type: System.String
DefaultValue: GET
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ResourceURI

Defines the resource uri (url) path to use when creating the API call

The path is appended to the base URI defined by Add-DarkWebIDBaseURI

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

### -TimeoutSec

Defines how many seconds to wait for a response before the request fails

Default value: 30

```yaml
Type: System.Int32
DefaultValue: 30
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

### -UriFilter

Defines the query string parameters of the request as a hashtable

An array value repeats the parameter name, a null value is skipped, a boolean is sent in
lower case, & a date is sent as 'yyyy-MM-dd HH:mm:ss'

```yaml
Type: System.Collections.Hashtable
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 2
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

N/A


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DarkWebID/site/Internal/Invoke-DarkWebIDRequest.html)
