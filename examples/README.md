############
#   Info   #
############

# David Schulte (Celerium)
# Automation & Samples

A place for DarkWebID's user community to learn ways of automating their dark web monitoring with Dark Web ID

Set your user name & password with `Add-DarkWebIDAPIKey` (or the `DarkWebID_USER_NAME` & `DarkWebID_API_KEY` environment variables) or use the `-UserName` & `-ApiKey` parameters of the scripts.

The report & overview examples only use read-only (GET) requests. The provisioning example creates data & sends a welcome email, run it with `-WhatIf` first.

:warning: Compromise data holds personal data & can hold leaked passwords, handle the output & exported files with care.

|Script                                        |Changes data|Description                                                                                  |
|----------------------------------------------|------------|---------------------------------------------------------------------------------------------|
|Invoke-CompromiseReportExample.ps1            |No          |Returns (and optionally exports to CSV) the compromises of a date range                      |
|Invoke-OrganizationOverviewExample.ps1        |No          |Shows the domains, compromise counts, & notification settings of the organizations           |
|Invoke-OrganizationProvisioningExample.ps1    |Yes         |Creates an organization with its notification & reporting preferences, domains, & first user |

Dark Web ID documentation:

- [Dark Web ID API documentation (login required)](https://secure.darkwebid.com/api)
- [How to enable API access](https://help.darkwebid.kaseya.com/help/Content/how-to/how-can-i-enable-api-access-for-id-agent.html)
- [Organization provisioning tool](https://help.darkwebid.kaseya.com/help/Content/api/organization-provisioning-tool.htm)
