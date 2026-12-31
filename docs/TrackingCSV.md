---
title: Tracking CSV
parent: Home
nav_order: 2
---

# Tracking CSV

When updating the documentation for this project, the tracking CSV plays a huge part in organizing of the markdown documents. Any new functions or endpoints should be added to the tracking CSV when publishing an updated module or documentation version.

{: .warning }
I recommend downloading the CSV from the link provided rather then viewing the table below.

[Tracking CSV](https://github.com/Celerium/Celerium.DarkWebID/blob/main/docs/endpoints.csv)

---

## CSV markdown table

|Category|EndpointUri|Method|Function|Example|Complete|Notes|
|--------|-----------|------|--------|-------|--------|-----|
|Internal||GET|Invoke-DarkWebIDRequest|N/A|Yes||
|Internal||GET|ConvertTo-DarkWebIDValue|N/A|Yes||
|Internal||PUT|Add-DarkWebIDAPIKey|N/A|Yes||
|Internal||GET|Get-DarkWebIDAPIKey|N/A|Yes||
|Internal||DELETE|Remove-DarkWebIDAPIKey|N/A|Yes||
|Internal||GET|Test-DarkWebIDAPIKey|N/A|Yes||
|Internal||PUT|Add-DarkWebIDBaseURI|N/A|Yes||
|Internal||GET|Get-DarkWebIDBaseURI|N/A|Yes||
|Internal||DELETE|Remove-DarkWebIDBaseURI|N/A|Yes||
|Internal||PUT|Export-DarkWebIDModuleSettings|N/A|Yes||
|Internal||GET|Get-DarkWebIDModuleSettings|N/A|Yes||
|Internal||GET|Import-DarkWebIDModuleSettings|N/A|Yes||
|Internal||DELETE|Remove-DarkWebIDModuleSettings|N/A|Yes||
|Organizations|/services/v2/organization|GET|Get-DarkWebIDOrganization|Invoke-OrganizationOverviewExample|Yes||
|Organizations|/services/v2/organization|POST|New-DarkWebIDOrganization|Invoke-OrganizationProvisioningExample|Yes||
|Organizations|/services/v2/organization/{organization_id}|PATCH|Set-DarkWebIDOrganization|N/A|Yes||
|Organizations|/services/v2/organization/{organization_id}|DELETE|Remove-DarkWebIDOrganization|N/A|Yes||
|Organizations|/services/v2/organization/notification/{organization_id}|GET|Get-DarkWebIDOrganizationNotification|N/A|Yes||
|Organizations|/services/v2/organization/notification/{organization_id}|PUT|Set-DarkWebIDOrganizationNotification|Invoke-OrganizationProvisioningExample|Yes||
|Organizations|/services/v2/organization/reporting-preferences/{organization_id}|GET|Get-DarkWebIDOrganizationReportingPreference|N/A|Yes||
|Organizations|/services/v2/organization/reporting-preferences/{organization_id}|PUT|Set-DarkWebIDOrganizationReportingPreference|Invoke-OrganizationProvisioningExample|Yes||
|Organizations|/services/organization.json|GET|Get-DarkWebIDOrganizationSummary|Invoke-OrganizationOverviewExample|Yes|API v1|
|Organizations|/services/organization/{uuid}.json|GET|Get-DarkWebIDOrganizationSummary|Invoke-OrganizationOverviewExample|Yes|API v1|
|SupplyChains|/services/supplychain.json|GET|Get-DarkWebIDSupplyChain|N/A|Yes|API v1|
|SupplyChains|/services/supplychain/{uuid}.json|GET|Get-DarkWebIDSupplyChain|N/A|Yes|API v1|
|Compromises|/services/compromise.json|GET|Get-DarkWebIDCompromise|Invoke-CompromiseReportExample|Yes|API v1|
|Compromises|/services/compromise/{uuid}.json|GET|Get-DarkWebIDCompromise|N/A|Yes|API v1|
|Compromises|/services/compromise/{uuid}|PUT|Set-DarkWebIDCompromise|N/A|Yes|API v1|
|Users|/services/user.json|GET|Get-DarkWebIDUser|N/A|Yes|API v1|
|Users|/services/user/{uuid}.json|GET|Get-DarkWebIDUser|N/A|Yes|API v1|
|Users|/services/v2/organization/{organization_id}/user|GET|Get-DarkWebIDOrganizationUser|N/A|Yes||
|Users|/services/v2/user|POST|New-DarkWebIDUser|Invoke-OrganizationProvisioningExample|Yes|Sends a welcome email|
|Users|/services/v2/user/{user_id}|PATCH|Set-DarkWebIDUser|N/A|Yes||
|Users|/services/v2/user/{user_id}|DELETE|Remove-DarkWebIDUser|N/A|Yes||
|Users|/services/v2/user/{user_id}/preferences|GET|Get-DarkWebIDUserPreference|N/A|Yes||
|Users|/services/v2/user/{user_id}/preferences|PUT|Set-DarkWebIDUserPreference|N/A|Yes||
|LiveSearch|/services/livesearch.json|GET|Get-DarkWebIDLiveSearch|N/A|Yes|API v1|
|Reporting|/services/v2/reporting/{organization_id}|GET|Get-DarkWebIDReporting|N/A|Yes||
|Reporting|/services/v2/reporting/{organization_id}|PUT|Set-DarkWebIDReporting|N/A|Yes||
|Monitors|/services/v2/monitor/{organization_id}/domain|GET|Get-DarkWebIDMonitorDomain|N/A|Yes||
|Monitors|/services/v2/monitor/{organization_id}/domain|POST|New-DarkWebIDMonitorDomain|Invoke-OrganizationProvisioningExample|Yes||
|Monitors|/services/v2/monitor/{organization_id}/domain/{domain_id}|DELETE|Remove-DarkWebIDMonitorDomain|N/A|Yes|Also removes the compromises of the domain|
