---
Module Name: Celerium.DarkWebID
online version: https://github.com/Celerium/Celerium.DarkWebID
title: Home
has_children: true
layout: default
nav_order: 1
---

<h1 align="center">
  <br>
  <a href="https://www.darkwebid.com"><img src="https://raw.githubusercontent.com/Celerium/Celerium.DarkWebID/refs/heads/main/.github/images/PoSHGallery_Celerium.DarkWebID.png" alt="Celerium.DarkWebID" width="200"></a>
  <br>
  Celerium.DarkWebID
  <br>
</h1>

[![CI][CI-shield]][CI-url]
[![GitHub_Pages][GitHub_Pages-shield]][GitHub_Pages-url]

[![PoshGallery_Version][PoshGallery_Version-shield]][PoshGallery_Version-url]
[![PoshGallery_Platforms][PoshGallery_Platforms-shield]][PoshGallery_Platforms-url]
[![PoshGallery_Downloads][PoshGallery_Downloads-shield]][PoshGallery_Downloads-url]
[![codeSize][codeSize-shield]][codeSize-url]

[![Contributors][contributors-shield]][contributors-url]
[![Forks][forks-shield]][forks-url]
[![Stargazers][stars-shield]][stars-url]
[![Issues][issues-shield]][issues-url]

[![GitHub_License][GitHub_License-shield]][GitHub_License-url]

<a name="readme-top"></a>

<!-- PROJECT LOGO -->
<br />
<div align="center">
  <a href="https://www.darkwebid.com">
    <img src="https://raw.githubusercontent.com/Celerium/Celerium.DarkWebID/refs/heads/main/.github/images/PoSHGitHub_Celerium.DarkWebID.png" alt="Logo" width="200">
  </a>

  <p align="center">
    <a href="https://www.powershellgallery.com/packages/Celerium.DarkWebID" target="_blank">PowerShell Gallery</a>
    ·
    <a href="https://github.com/Celerium/Celerium.DarkWebID/issues/new/choose" target="_blank">Report Bug</a>
    ·
    <a href="https://github.com/Celerium/Celerium.DarkWebID/issues/new/choose" target="_blank">Request Feature</a>
  </p>
</div>

---

## About The Project

The [Celerium.DarkWebID](https://www.powershellgallery.com/packages/Celerium.DarkWebID) PowerShell wrapper offers a way to read and manage data with the [Dark Web ID](https://www.darkwebid.com) REST API. This module serves to abstract away the details of interacting with Dark Web ID's API endpoints in such a way that is consistent with PowerShell nomenclature. This gives Dark Web ID partners, system administrators, and PowerShell developers a convenient and familiar way of using Dark Web ID's data to report on compromises, onboard customers, and create documentation scripts, automation, dashboards, and integrations.

- :book: **Celerium.DarkWebID** project documentation can be found on [Github Pages](https://celerium.github.io/Celerium.DarkWebID/)
- :book: Dark Web ID's API documentation is found at [secure.darkwebid.com/api](https://secure.darkwebid.com/api) (login required), a copy of the API spec is kept in [docs/DarkWebID-2.0.json](https://github.com/Celerium/Celerium.DarkWebID/blob/main/docs/DarkWebID-2.0.json)

Every endpoint of the Dark Web ID API is tracked in the [endpoints.csv](https://github.com/Celerium/Celerium.DarkWebID/blob/main/docs/endpoints.csv) file.

In order to maintain PowerShell best practices, only approved verbs are used and PowerShell's `verb-noun` nomenclature is respected. Each noun is prefixed with `DarkWebID` in an attempt to prevent naming problems.

- GET -> `Get-`
- POST -> `New-`
- PUT\PATCH -> `Set-`
- DELETE -> `Remove-`

For example, one might access the `/services/v2/organization` endpoint by running the following PowerShell command:

```posh
Get-DarkWebIDOrganization
```

- Every function (public & private) also has a short alias that replaces `DarkWebID` with `DWI`, such as `Get-DWIOrganization` & `Add-DWIAPIKey`. All aliases match the pattern `*-DWI*`
- All commands, parameters, & variables use PascalCase, such as `OrganizationId`, `BeginDate`, & `CleanBillEmail`
- Names are used instead of the numbers of the API, such as `-Industry 'Legal'` or `-RecordStatus Resolved`
- The unix timestamps of the compromises are also returned as UTC dates, `OccurredUtc` & `DetectedUtc`
- Lists are returned as items, use `-Raw` to get the response of the API as is

### API versions

The Dark Web ID API has two generations that are both used by this module. Their ids are **not** interchangeable.

|                |API v1 (`/services/*.json`)                          |API v2 (`/services/v2/*`)                                                  |
|----------------|-----------------------------------------------------|---------------------------------------------------------------------------|
|Ids             |UUIDs                                                |Integers (domain monitors use a 24 character id)                           |
|Used for        |Organization summaries, supply chains, compromises, users of the account, & live search |Provisioning organizations, users, domains, preferences, & report delivery |
|First page      |`-Page 0`                                            |`-Page 1`                                                                  |
|Page size       |Default & maximum 200                                |Default 100, maximum 200                                                   |
|Functions       |`Get-DarkWebIDOrganizationSummary`, `Get-DarkWebIDSupplyChain`, `Get-DarkWebIDCompromise`, `Set-DarkWebIDCompromise`, `Get-DarkWebIDUser`, `Get-DarkWebIDLiveSearch` |Every other function |

Organizations have both an integer `id` (v2) & a `uuid`. Use the `uuid` to find the same organization in the v1 API.

:warning: **Compromise & live search output can hold leaked passwords & personal data.** Do not write it to logs, transcripts, tickets, or files that others can read, select only the properties you need, & remove exported files when you no longer need them.

<p align="right">(<a href="#readme-top">back to top</a>)</p>

## Install

This module can be installed directly from the [PowerShell Gallery](https://www.powershellgallery.com/packages/Celerium.DarkWebID) with the following command:

```posh
Install-Module -Name Celerium.DarkWebID
```

- :information_source: This module supports Windows PowerShell 5.1 and PowerShell 7+ on Windows, Linux, & macOS. Every change is tested on all of them by the [CI workflow](https://github.com/Celerium/Celerium.DarkWebID/blob/main/.github/workflows/ci.yml).
- :information_source: If you are running an older version of PowerShell, or if PowerShellGet is unavailable, you can manually download the *main* branch and place the latest version of *Celerium.DarkWebID* from the build folder into the *(default)* `C:\Program Files\WindowsPowerShell\Modules` folder.

**Celerium.DarkWebID** project documentation can be found on [Github Pages](https://celerium.github.io/Celerium.DarkWebID/)

- A full list of functions can be retrieved by running `Get-Command -Module Celerium.DarkWebID`.
- Help info and a list of parameters can be found by running `Get-Help <command name>`, such as:

```posh
Get-Help Get-DarkWebIDCompromise
Get-Help Get-DarkWebIDCompromise -Full
```

- Use wildcards (or the `DWI` alias) to find the function for an endpoint:

```posh
Get-Command -Module Celerium.DarkWebID -Name *Organization*
Get-Command -Name *-DWI*
```

<p align="right">(<a href="#readme-top">back to top</a>)</p>

## Initial Setup

### Requirements

The API access is set up in Dark Web ID by an administrator, see [How can I enable API access](https://help.darkwebid.kaseya.com/help/Content/how-to/how-can-i-enable-api-access-for-id-agent.html).

- A **partner user** of Dark Web ID
- **Permit access to web services** must be turned on for that user
- The public **IPv4 address** that the requests come from must be on the IP whitelist of that user
- A **Dark Web ID specific password**, it is not the same as your KaseyaOne password

The provisioning endpoints are described in the [organization provisioning tool](https://help.darkwebid.kaseya.com/help/Content/api/organization-provisioning-tool.htm) help.

### Configure the module

After installing this module, you will need to configure your *API data* that is used to talk with the Dark Web ID API.

1. [**optional**] Run `Add-DarkWebIDBaseURI`
   - `https://secure.darkwebid.com` is used by default. Only `https` is supported
   <br>

2. Run `Add-DarkWebIDAPIKey -UserName 'user@example.com'`
   - It will prompt you to enter your **Dark Web ID password** as a secure string, or use `-ApiKey` \ `-ApiKeySecureString`
   - The user name & password are sent with HTTP Basic authentication, the module never writes the password to the verbose output, error messages, or the debug variables
   <br>

3. [**optional**] Run `Test-DarkWebIDAPIKey`
   - Makes a single GET request to the `/services/v2/organization` endpoint to validate the base uri & credentials
   <br>

4. [**optional**] Run `Export-DarkWebIDModuleSettings`
   - This will create a config file at `%UserProfile%\Celerium.DarkWebID` that holds the *base uri*, *user name*, & *password* information.
   - Next time you run `Import-Module -Name Celerium.DarkWebID`, this configuration file will automatically be loaded.
   - :warning: Exporting module settings encrypts your password in a format that can **only be unencrypted by the user principal** that encrypted the secret. It makes use of .NET DPAPI, which for Windows uses reversible encrypted tied to your user principal. This means that you **cannot copy** your configuration file to another computer or user account and expect it to work.
   - :warning: However in Linux\Unix operating systems the secret keys are more obfuscated than encrypted so it is recommend to use environment variables or a more secure & cross-platform storage method.

**Environment variables** (recommended for CI\CD, Linux, & macOS) are loaded when the module is imported and take precedence over the configuration file:

```posh
$env:DarkWebID_USER_NAME    = 'user@example.com'
$env:DarkWebID_API_KEY      = 'your-dark-web-id-password'
# $env:DarkWebID_BASE_URI   = 'https://secure.darkwebid.com'
Import-Module -Name Celerium.DarkWebID
```

<p align="right">(<a href="#readme-top">back to top</a>)</p>

## Usage

Calling an API endpoint is as simple as running its `*-DarkWebID*` function.

```posh
# The organizations that are managed by your user
Get-DarkWebIDOrganization

# The compromise count, monitored domains, emails, & IPs of every organization
Get-DarkWebIDOrganizationSummary -AllResults

# The compromises of the last 7 days without showing passwords
Get-DarkWebIDCompromise -BeginDate (Get-Date).AddDays(-7) -AllResults |
    Select-Object uuid, DetectedUtc, search_value, record_type, record_status

# The domains that are monitored for an organization
Get-DarkWebIDMonitorDomain -OrganizationId 123

# The users of an organization
Get-DarkWebIDOrganizationUser -OrganizationId 123
```

- `-BeginDate` & `-EndDate` filter on the date that Dark Web ID imported the compromise & are sent as entered
- GET requests are retried when the server is rate limiting or temporarily unavailable, requests that change data are never retried
- The full list of endpoints & their functions is tracked in the [endpoints.csv](https://github.com/Celerium/Celerium.DarkWebID/blob/main/docs/endpoints.csv) file and on [Github Pages](https://celerium.github.io/Celerium.DarkWebID/).
- Example scripts can be found in the [examples](https://github.com/Celerium/Celerium.DarkWebID/tree/main/examples) folder of this repository.

### Paging

The list functions return one page unless `-AllResults` is used.

```posh
# The second page of 50 organizations (API v2, the first page is 1)
Get-DarkWebIDOrganization -Page 2 -Limit 50

# The second page of 50 compromises (API v1, the first page is 0)
Get-DarkWebIDCompromise -Page 1 -Limit 50

# Every organization, the pages are requested one after another
Get-DarkWebIDOrganization -AllResults

# The response of the API, including the paging details
(Get-DarkWebIDOrganization -Raw).meta
```

`Get-DarkWebIDLiveSearch` has no `-Page` or `-Limit`, it supports `-AllResults` & `-Raw`.

### Pipeline

Objects can be piped to the functions that need their id.

```posh
# The notification settings of every organization
Get-DarkWebIDOrganization -AllResults | Get-DarkWebIDOrganizationNotification

# The preferences of every user of an organization
Get-DarkWebIDOrganizationUser -OrganizationId 123 | Get-DarkWebIDUserPreference

# Set the new compromises of the last day to in progress (-WhatIf only shows what would happen)
Get-DarkWebIDCompromise -BeginDate (Get-Date).AddDays(-1) -AllResults |
    Where-Object { $_.record_status -eq 0 } |
    Set-DarkWebIDCompromise -RecordStatus InProgress -WhatIf
```

### Changing data

Every `New-`, `Set-`, & `Remove-` function supports `-WhatIf` & `-Confirm`.

The `Remove-` functions have a `ConfirmImpact` of **High**, so PowerShell asks for confirmation before anything is deleted. Use `-Confirm:$false` in unattended scripts only after testing with `-WhatIf`.

```posh
Set-DarkWebIDOrganization -OrganizationId 123 -Status $false -WhatIf

# Deletes are permanent, removing a domain also removes its compromises
Get-DarkWebIDMonitorDomain -OrganizationId 123 |
    Where-Object { $_.value -eq 'example.com' } |
    Remove-DarkWebIDMonitorDomain -WhatIf

Remove-DarkWebIDUser -UserId 456 -WhatIf
Remove-DarkWebIDOrganization -OrganizationId 123 -WhatIf
```

`Remove-DarkWebIDOrganization` & `Remove-DarkWebIDUser` do not take their id from the pipeline, it must be given explicitly.

### Provisioning a new organization

A complete onboarding of a new organization. Dark Web ID needs a few seconds before a new organization or user is available, so the next request can fail with a `403` or `404` when it is sent too fast.

```posh
# 1. Organization
$Organization = New-DarkWebIDOrganization -Title 'Contoso' -Industry 'Legal' -EmployeeCount '11-50'

# Dark Web ID needs a few seconds before the new organization is available
Start-Sleep -Seconds 10

# 2. Notification preferences (this replaces every notification preference)
$Notification = @{
    OrganizationId              = $Organization.id
    NotificationPreference      = 'Monthly'
    NotificationDateFormat      = 'M/D/Y'
    NotificationEmailAddress    = 'alerts@example.com'
    CleanBillEmail              = $false
}
Set-DarkWebIDOrganizationNotification @Notification

# 3. Reporting preference (every value is mandatory)
$ReportingPreference = @{
    OrganizationId              = $Organization.id
    DateFormat                  = 'M/D/Y'
    ExecutiveSummary            = $true
    BenchmarkAverages           = $true
    Monitoring                  = $true
    OrganizationalCompromises   = $true
    Breaches                    = $true
    DarkWebBenefits             = $true
}
Set-DarkWebIDOrganizationReportingPreference @ReportingPreference

# 4. Monitor a domain
New-DarkWebIDMonitorDomain -OrganizationId $Organization.id -Domain 'example.com'

# 5. First user, Dark Web ID sends the user a welcome email
$User = New-DarkWebIDUser -OrganizationId $Organization.id -FirstName 'John' -LastName 'Doe' -Email 'user@example.com'

# [optional] The preferences of the user, after the new user is available
Start-Sleep -Seconds 10
Set-DarkWebIDUserPreference -UserId $User.id -NotificationPreference 'Monthly' -DateFormat 'M/D/Y'
```

The [Invoke-OrganizationProvisioningExample.ps1](https://github.com/Celerium/Celerium.DarkWebID/blob/main/examples/Invoke-OrganizationProvisioningExample.ps1) script runs these steps with retries & supports `-WhatIf`.

### Supported functions

The module has **25** public functions in **7** categories that cover the **29** endpoints of the Dark Web ID API.

|Category       |EndpointUri                                                        |Method  |Function                                      |Example                               |
|---------------|-------------------------------------------------------------------|--------|----------------------------------------------|--------------------------------------|
|Organizations  |/services/v2/organization                                          |GET     |Get-DarkWebIDOrganization                     |Invoke-OrganizationOverviewExample    |
|Organizations  |/services/v2/organization                                          |POST    |New-DarkWebIDOrganization                     |Invoke-OrganizationProvisioningExample|
|Organizations  |/services/v2/organization/{organization_id}                        |PATCH   |Set-DarkWebIDOrganization                     |N/A                                   |
|Organizations  |/services/v2/organization/{organization_id}                        |DELETE  |Remove-DarkWebIDOrganization                  |N/A                                   |
|Organizations  |/services/v2/organization/notification/{organization_id}           |GET     |Get-DarkWebIDOrganizationNotification         |N/A                                   |
|Organizations  |/services/v2/organization/notification/{organization_id}           |PUT     |Set-DarkWebIDOrganizationNotification         |Invoke-OrganizationProvisioningExample|
|Organizations  |/services/v2/organization/reporting-preferences/{organization_id}  |GET     |Get-DarkWebIDOrganizationReportingPreference  |N/A                                   |
|Organizations  |/services/v2/organization/reporting-preferences/{organization_id}  |PUT     |Set-DarkWebIDOrganizationReportingPreference  |Invoke-OrganizationProvisioningExample|
|Organizations  |/services/organization.json                                        |GET     |Get-DarkWebIDOrganizationSummary              |Invoke-OrganizationOverviewExample    |
|Organizations  |/services/organization/{uuid}.json                                 |GET     |Get-DarkWebIDOrganizationSummary              |Invoke-OrganizationOverviewExample    |
|SupplyChains   |/services/supplychain.json                                         |GET     |Get-DarkWebIDSupplyChain                      |N/A                                   |
|SupplyChains   |/services/supplychain/{uuid}.json                                  |GET     |Get-DarkWebIDSupplyChain                      |N/A                                   |
|Compromises    |/services/compromise.json                                          |GET     |Get-DarkWebIDCompromise                       |Invoke-CompromiseReportExample        |
|Compromises    |/services/compromise/{uuid}.json                                   |GET     |Get-DarkWebIDCompromise                       |N/A                                   |
|Compromises    |/services/compromise/{uuid}                                        |PUT     |Set-DarkWebIDCompromise                       |N/A                                   |
|Users          |/services/user.json                                                |GET     |Get-DarkWebIDUser                             |N/A                                   |
|Users          |/services/user/{uuid}.json                                         |GET     |Get-DarkWebIDUser                             |N/A                                   |
|Users          |/services/v2/organization/{organization_id}/user                   |GET     |Get-DarkWebIDOrganizationUser                 |N/A                                   |
|Users          |/services/v2/user                                                  |POST    |New-DarkWebIDUser                             |Invoke-OrganizationProvisioningExample|
|Users          |/services/v2/user/{user_id}                                        |PATCH   |Set-DarkWebIDUser                             |N/A                                   |
|Users          |/services/v2/user/{user_id}                                        |DELETE  |Remove-DarkWebIDUser                          |N/A                                   |
|Users          |/services/v2/user/{user_id}/preferences                            |GET     |Get-DarkWebIDUserPreference                   |N/A                                   |
|Users          |/services/v2/user/{user_id}/preferences                            |PUT     |Set-DarkWebIDUserPreference                   |N/A                                   |
|LiveSearch     |/services/livesearch.json                                          |GET     |Get-DarkWebIDLiveSearch                       |N/A                                   |
|Reporting      |/services/v2/reporting/{organization_id}                           |GET     |Get-DarkWebIDReporting                        |N/A                                   |
|Reporting      |/services/v2/reporting/{organization_id}                           |PUT     |Set-DarkWebIDReporting                        |N/A                                   |
|Monitors       |/services/v2/monitor/{organization_id}/domain                      |GET     |Get-DarkWebIDMonitorDomain                    |N/A                                   |
|Monitors       |/services/v2/monitor/{organization_id}/domain                      |POST    |New-DarkWebIDMonitorDomain                    |Invoke-OrganizationProvisioningExample|
|Monitors       |/services/v2/monitor/{organization_id}/domain/{domain_id}          |DELETE  |Remove-DarkWebIDMonitorDomain                 |N/A                                   |

### Development

The module is built from the files in this repository with the scripts in the [build](https://github.com/Celerium/Celerium.DarkWebID/tree/main/build) folder. The same steps are run by the GitHub Actions workflows in [.github/workflows](https://github.com/Celerium/Celerium.DarkWebID/tree/main/.github/workflows) on Windows PowerShell 5.1, PowerShell 7+ on Windows, Linux, & macOS.

|Script                           |Description                                                                                                           |
|---------------------------------|----------------------------------------------------------------------------------------------------------------------|
|Install-Prerequisites.ps1        |Installs (the latest stable) ModuleBuilder, Pester, Microsoft.PowerShell.PlatyPS, & PSScriptAnalyzer                  |
|Update-ModuleManifestExports.ps1 |Syncs the `NestedModules`, `FunctionsToExport`, & `AliasesToExport` of the manifest with the files (`-Check` for CI)  |
|New-Command.ps1                  |Scaffolds a new public or private function with its help & manifest entries                                           |
|Invoke-ModuleBuild.ps1           |Syncs the manifest exports, then builds the module into `build/Celerium.DarkWebID/<version>` (one .psd1 & one .psm1, not committed)|
|Invoke-PesterTests.ps1           |Runs the Pester tests against the source or built module                                                              |
|Invoke-HelpContent.ps1           |Regenerates the GitHub pages documentation (`docs/site`) & the external help (`docs/en-US`) with PlatyPS v1           |
|Publish-CeleriumModule.ps1       |Publishes the built module to the PowerShell Gallery                                                                  |
|Get-DarkWebIDSpec.ps1            |Downloads the Dark Web ID API spec & saves it as json                                                                 |
|Compare-DarkWebIDSpec.ps1        |Compares the published API spec with the local spec in the `docs` folder                                              |
|ConvertTo-DarkWebIDSpecJson.ps1  |Converts the JavaScript file that Dark Web ID publishes the API spec in to json                                       |

```posh
./build/Install-Prerequisites.ps1
./build/Update-ModuleManifestExports.ps1
./build/Invoke-ModuleBuild.ps1 -Version 1.0.0
./build/Invoke-PesterTests.ps1 -Version 1.0.0 -BuildTarget built
```

When a function is added, renamed, or removed run `./build/Update-ModuleManifestExports.ps1` (the build also runs it) and add the endpoint to `docs/endpoints.csv`.

**API spec** - The spec is stored in [docs/DarkWebID-2.0.json](https://github.com/Celerium/Celerium.DarkWebID/blob/main/docs/DarkWebID-2.0.json). Dark Web ID does not publish it as a json file, it is converted from a public JavaScript file of the API documentation, so no credentials are needed. The [api-spec.yml](https://github.com/Celerium/Celerium.DarkWebID/blob/main/.github/workflows/api-spec.yml) workflow compares the published spec with the local one every week.

**Live tests** make a few real, read-only GET requests to the Dark Web ID API and are only run when the `Live` tag is included. The tests that need to sign in use the following environment variables & are skipped without them:

```posh
$env:DarkWebID_USER_NAME    = 'user@example.com'
$env:DarkWebID_API_KEY      = 'your-dark-web-id-password'
./build/Invoke-PesterTests.ps1 -Version 1.0.0 -IncludeTag Live -ExcludeTag Online
```

<p align="right">(<a href="#readme-top">back to top</a>)</p>

---

## Contributing

Contributions are what makes the open-source community such an amazing place to learn, inspire, and create. Any contributions you make are **greatly appreciated**.

If you have a suggestion that would make this better, please fork the repo and create a pull request. You can also simply open an issue with the tag "enhancement".
Don't forget to give the project a star! Thanks again!

See the [CONTRIBUTING](https://github.com/Celerium/Celerium.DarkWebID/blob/main/.github/CONTRIBUTING.md) guide for more information about contributing.

<p align="right">(<a href="#readme-top">back to top</a>)</p>

## License

Distributed under the MIT license. See [LICENSE](https://github.com/Celerium/Celerium.DarkWebID/blob/main/LICENSE) for more information.

[![GitHub_License][GitHub_License-shield]][GitHub_License-url]

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- MARKDOWN LINKS & IMAGES -->
<!-- https://www.markdownguide.org/basic-syntax/#reference-style-links -->

[CI-shield]:                        https://img.shields.io/github/actions/workflow/status/Celerium/Celerium.DarkWebID/ci.yml?style=for-the-badge&label=CI
[CI-url]:                           https://github.com/Celerium/Celerium.DarkWebID/actions/workflows/ci.yml

[GitHub_Pages-shield]:              https://img.shields.io/github/actions/workflow/status/celerium/Celerium.DarkWebID/pages%2Fpages-build-deployment?style=for-the-badge&label=GitHub%20Pages
[GitHub_Pages-url]:                 https://github.com/Celerium/Celerium.DarkWebID/actions/workflows/pages/pages-build-deployment

[GitHub_License-shield]:            https://img.shields.io/github/license/celerium/Celerium.DarkWebID?style=for-the-badge
[GitHub_License-url]:               https://github.com/Celerium/Celerium.DarkWebID/blob/main/LICENSE

[PoshGallery_Version-shield]:       https://img.shields.io/powershellgallery/v/Celerium.DarkWebID?include_prereleases&style=for-the-badge
[PoshGallery_Version-url]:          https://www.powershellgallery.com/packages/Celerium.DarkWebID

[PoshGallery_Platforms-shield]:     https://img.shields.io/powershellgallery/p/Celerium.DarkWebID?style=for-the-badge
[PoshGallery_Platforms-url]:        https://www.powershellgallery.com/packages/Celerium.DarkWebID

[PoshGallery_Downloads-shield]:     https://img.shields.io/powershellgallery/dt/Celerium.DarkWebID?style=for-the-badge
[PoshGallery_Downloads-url]:        https://www.powershellgallery.com/packages/Celerium.DarkWebID

[codeSize-shield]:                  https://img.shields.io/github/repo-size/celerium/Celerium.DarkWebID?style=for-the-badge
[codeSize-url]:                     https://github.com/Celerium/Celerium.DarkWebID

[contributors-shield]:              https://img.shields.io/github/contributors/celerium/Celerium.DarkWebID?style=for-the-badge
[contributors-url]:                 https://github.com/Celerium/Celerium.DarkWebID/graphs/contributors

[forks-shield]:                     https://img.shields.io/github/forks/celerium/Celerium.DarkWebID?style=for-the-badge
[forks-url]:                        https://github.com/Celerium/Celerium.DarkWebID/network/members

[stars-shield]:                     https://img.shields.io/github/stars/celerium/Celerium.DarkWebID?style=for-the-badge
[stars-url]:                        https://github.com/Celerium/Celerium.DarkWebID/stargazers

[issues-shield]:                    https://img.shields.io/github/issues/Celerium/Celerium.DarkWebID?style=for-the-badge
[issues-url]:                       https://github.com/Celerium/Celerium.DarkWebID/issues
