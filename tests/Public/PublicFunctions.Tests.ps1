<#
.NOTES
    Copyright 1990-2026 Celerium

    NAME: PublicFunctions.Tests.ps1
    Type: PowerShell

        AUTHOR:  David Schulte
        DATE:    2026-12-30
        EMAIL:   celerium@Celerium.org

.SYNOPSIS
    Pester tests for the public functions of the Dark Web ID module

.DESCRIPTION
    Pester tests for the public functions of the Dark Web ID module, Invoke-WebRequest is mocked so
    that nothing is sent to Dark Web ID

.PARAMETER ModuleName
    The name of the local module to import

    Default value: Celerium.DarkWebID

.PARAMETER Version
    The version of the local module to import

    If the 'buildTarget' is set to 'built' this parameter is also used to find the built module

.PARAMETER BuildTarget
    Which version of the module to run tests against

    Allowed values:
        'built', 'notBuilt'

.EXAMPLE
    Invoke-Pester -Path .\PublicFunctions.Tests.ps1

.LINK
    https://celerium.org

#>

#Requires -Version 5.1
#Requires -Modules @{ ModuleName='Pester'; ModuleVersion='6.0.0' }

[CmdletBinding()]
param (
    [Parameter(Mandatory = $false)]
    [ValidateNotNullOrEmpty()]
    [string]$ModuleName = 'Celerium.DarkWebID',

    [Parameter(Mandatory=$true)]
    [ValidateNotNullOrEmpty()]
    [string]$Version,

    [Parameter(Mandatory=$true)]
    [ValidateSet('built','notBuilt')]
    [string]$BuildTarget
)

BeforeDiscovery {

    $PesterTestName = (Get-Item -Path $PSCommandPath).Name

    $TestsPath = $PSScriptRoot
    while ($TestsPath -and -not (Test-Path -Path (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1'))) { $TestsPath = Split-Path -Path $TestsPath -Parent }
    . (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1')

    $Uuid       = '3f2504e0-4f89-41d3-9a0c-0305e82c3301'
    $DomainId   = '65b37f148ef6d2aa8d03a712'

    # One case per endpoint: the call, the request that it has to send, & for writes the exact body
    $EndpointCases = @(
        @{ Function = 'Get-DarkWebIDOrganization'; Method = 'GET'; Uri = '/services/v2/organization'
            Action = { Get-DarkWebIDOrganization } }
        @{ Function = 'New-DarkWebIDOrganization'; Method = 'POST'; Uri = '/services/v2/organization'
            Body = '{"title":"Contoso","industry":9,"employee_count":1,"subscriptions":{"supply_chain":true}}'
            Action = { New-DarkWebIDOrganization -Title 'Contoso' -Industry 'Legal' -EmployeeCount '11-50' -SupplyChain $true -Confirm:$false } }
        @{ Function = 'Set-DarkWebIDOrganization'; Method = 'PATCH'; Uri = '/services/v2/organization/123'
            Body = '{"title":"Contoso Ltd","industry":20,"employee_count":4,"status":false,"subscriptions":{"supply_chain":false}}'
            Action = { Set-DarkWebIDOrganization -OrganizationId 123 -Title 'Contoso Ltd' -Industry 'Other' -EmployeeCount '251+' -Status $false -SupplyChain $false -Confirm:$false } }
        @{ Function = 'Remove-DarkWebIDOrganization'; Method = 'DELETE'; Uri = '/services/v2/organization/123'
            Action = { Remove-DarkWebIDOrganization -OrganizationId 123 -Confirm:$false } }
        @{ Function = 'Get-DarkWebIDOrganizationNotification'; Method = 'GET'; Uri = '/services/v2/organization/notification/123'
            Action = { Get-DarkWebIDOrganizationNotification -OrganizationId 123 } }
        @{ Function = 'Set-DarkWebIDOrganizationNotification'; Method = 'PUT'; Uri = '/services/v2/organization/notification/123'
            Body = '{"notification_preference":2,"clean_bill_email":true,"notification_date_format":1,"notification_email_addresses":["a@example.com"],"clean_bill_email_addresses":["b@example.com"],"clean_bill_email_reply_to":"c@example.com"}'
            Action = { Set-DarkWebIDOrganizationNotification -OrganizationId 123 -NotificationPreference DailyAndMonthly -CleanBillEmail $true -NotificationDateFormat 'D-M-Y' -NotificationEmailAddress 'a@example.com' -CleanBillEmailAddress 'b@example.com' -CleanBillEmailReplyTo 'c@example.com' -Confirm:$false } }
        @{ Function = 'Get-DarkWebIDOrganizationReportingPreference'; Method = 'GET'; Uri = '/services/v2/organization/reporting-preferences/123'
            Action = { Get-DarkWebIDOrganizationReportingPreference -OrganizationId 123 } }
        @{ Function = 'Set-DarkWebIDOrganizationReportingPreference'; Method = 'PUT'; Uri = '/services/v2/organization/reporting-preferences/123'
            Body = '{"date_format":0,"dw_executive_summary":true,"dw_benchmark_averages":false,"dw_monitoring":true,"dw_organizational_compromises":false,"dw_breaches":true,"darkweb_benefits":false}'
            Action = { Set-DarkWebIDOrganizationReportingPreference -OrganizationId 123 -DateFormat 'M/D/Y' -ExecutiveSummary $true -BenchmarkAverages $false -Monitoring $true -OrganizationalCompromises $false -Breaches $true -DarkWebBenefits $false -Confirm:$false } }
        @{ Function = 'Get-DarkWebIDOrganizationSummary'; Method = 'GET'; Uri = '/services/organization.json'
            Action = { Get-DarkWebIDOrganizationSummary } }
        @{ Function = 'Get-DarkWebIDOrganizationSummary'; Method = 'GET'; Uri = "/services/organization/$Uuid.json"
            Action = { Get-DarkWebIDOrganizationSummary -OrganizationUuid '3f2504e0-4f89-41d3-9a0c-0305e82c3301' } }
        @{ Function = 'Get-DarkWebIDSupplyChain'; Method = 'GET'; Uri = '/services/supplychain.json'
            Action = { Get-DarkWebIDSupplyChain } }
        @{ Function = 'Get-DarkWebIDSupplyChain'; Method = 'GET'; Uri = "/services/supplychain/$Uuid.json"
            Action = { Get-DarkWebIDSupplyChain -SupplyChainUuid '3f2504e0-4f89-41d3-9a0c-0305e82c3301' } }
        @{ Function = 'Get-DarkWebIDCompromise'; Method = 'GET'; Uri = '/services/compromise.json'
            Action = { Get-DarkWebIDCompromise } }
        @{ Function = 'Get-DarkWebIDCompromise'; Method = 'GET'; Uri = "/services/compromise/$Uuid.json"
            Action = { Get-DarkWebIDCompromise -CompromiseUuid '3f2504e0-4f89-41d3-9a0c-0305e82c3301' } }
        @{ Function = 'Set-DarkWebIDCompromise'; Method = 'PUT'; Uri = "/services/compromise/$Uuid"
            Body = '{"record_status":2}'
            Action = { Set-DarkWebIDCompromise -CompromiseUuid '3f2504e0-4f89-41d3-9a0c-0305e82c3301' -RecordStatus Resolved -Confirm:$false } }
        @{ Function = 'Get-DarkWebIDUser'; Method = 'GET'; Uri = '/services/user.json'
            Action = { Get-DarkWebIDUser } }
        @{ Function = 'Get-DarkWebIDUser'; Method = 'GET'; Uri = "/services/user/$Uuid.json"
            Action = { Get-DarkWebIDUser -UserUuid '3f2504e0-4f89-41d3-9a0c-0305e82c3301' } }
        @{ Function = 'Get-DarkWebIDOrganizationUser'; Method = 'GET'; Uri = '/services/v2/organization/123/user'
            Action = { Get-DarkWebIDOrganizationUser -OrganizationId 123 } }
        @{ Function = 'New-DarkWebIDUser'; Method = 'POST'; Uri = '/services/v2/user'
            Body = '{"organization_id":123,"first_name":"John","last_name":"Doe","email":"user@example.com","roles":[0]}'
            Action = { New-DarkWebIDUser -OrganizationId 123 -FirstName 'John' -LastName 'Doe' -Email 'user@example.com' -Confirm:$false } }
        @{ Function = 'Set-DarkWebIDUser'; Method = 'PATCH'; Uri = '/services/v2/user/45'
            Body = '{"first_name":"Jane","last_name":"Roe","roles":[1],"status":false}'
            Action = { Set-DarkWebIDUser -UserId 45 -FirstName 'Jane' -LastName 'Roe' -Role Privileged -Status $false -Confirm:$false } }
        @{ Function = 'Remove-DarkWebIDUser'; Method = 'DELETE'; Uri = '/services/v2/user/45'
            Action = { Remove-DarkWebIDUser -UserId 45 -Confirm:$false } }
        @{ Function = 'Get-DarkWebIDUserPreference'; Method = 'GET'; Uri = '/services/v2/user/45/preferences'
            Action = { Get-DarkWebIDUserPreference -UserId 45 } }
        @{ Function = 'Set-DarkWebIDUserPreference'; Method = 'PUT'; Uri = '/services/v2/user/45/preferences'
            Body = '{"notification_preference":1,"date_format":1}'
            Action = { Set-DarkWebIDUserPreference -UserId 45 -NotificationPreference Monthly -DateFormat 'D-M-Y' -Confirm:$false } }
        @{ Function = 'Get-DarkWebIDLiveSearch'; Method = 'GET'; Uri = '/services/livesearch.json?search=example.com'
            Action = { Get-DarkWebIDLiveSearch -Search 'example.com' } }
        @{ Function = 'Get-DarkWebIDReporting'; Method = 'GET'; Uri = '/services/v2/reporting/123'
            Action = { Get-DarkWebIDReporting -OrganizationId 123 } }
        @{ Function = 'Set-DarkWebIDReporting'; Method = 'PUT'; Uri = '/services/v2/reporting/123'
            Body = '{"recipients":["user@example.com"],"subject":"Report","body":"SGVsbG8=","monthly":true,"quarterly":false}'
            Action = { Set-DarkWebIDReporting -OrganizationId 123 -Recipient 'user@example.com' -Subject 'Report' -Body 'Hello' -Monthly $true -Quarterly $false -Confirm:$false } }
        @{ Function = 'Get-DarkWebIDMonitorDomain'; Method = 'GET'; Uri = '/services/v2/monitor/123/domain'
            Action = { Get-DarkWebIDMonitorDomain -OrganizationId 123 } }
        @{ Function = 'New-DarkWebIDMonitorDomain'; Method = 'POST'; Uri = '/services/v2/monitor/123/domain'
            Body = '{"domain":"example.com"}'
            Action = { New-DarkWebIDMonitorDomain -OrganizationId 123 -Domain 'example.com' -Confirm:$false } }
        @{ Function = 'Remove-DarkWebIDMonitorDomain'; Method = 'DELETE'; Uri = "/services/v2/monitor/123/domain/$DomainId"
            Action = { Remove-DarkWebIDMonitorDomain -OrganizationId 123 -DomainId '65b37f148ef6d2aa8d03a712' -Confirm:$false } }
    )

    $WriteCases = @($EndpointCases | Where-Object { $_.Method -ne 'GET' })

    $ListCases = @(
        @{ Function = 'Get-DarkWebIDOrganization'; Parameters = @{}; Version = 2 }
        @{ Function = 'Get-DarkWebIDOrganizationUser'; Parameters = @{ OrganizationId = 123 }; Version = 2 }
        @{ Function = 'Get-DarkWebIDMonitorDomain'; Parameters = @{ OrganizationId = 123 }; Version = 2 }
        @{ Function = 'Get-DarkWebIDOrganizationSummary'; Parameters = @{}; Version = 1 }
        @{ Function = 'Get-DarkWebIDSupplyChain'; Parameters = @{}; Version = 1 }
        @{ Function = 'Get-DarkWebIDCompromise'; Parameters = @{}; Version = 1 }
        @{ Function = 'Get-DarkWebIDUser'; Parameters = @{}; Version = 1 }
    )

    $SingleCases = @(
        @{ Function = 'Get-DarkWebIDOrganizationNotification'; Parameters = @{ OrganizationId = 123 } }
        @{ Function = 'Get-DarkWebIDOrganizationReportingPreference'; Parameters = @{ OrganizationId = 123 } }
        @{ Function = 'Get-DarkWebIDUserPreference'; Parameters = @{ UserId = 45 } }
        @{ Function = 'Get-DarkWebIDReporting'; Parameters = @{ OrganizationId = 123 } }
    )

    $PublicPath = Join-Path -Path (Join-Path -Path (Get-TestRootPath) -ChildPath $ModuleName) -ChildPath 'Public'
    $PublicCases = @(Get-ChildItem -Path $PublicPath -Filter '*.ps1' -Recurse | ForEach-Object { @{ Function = $_.BaseName; Category = $_.Directory.Name } })

    # Pester only exposes the keys of hashtables as variables in -ForEach tests
    $EndpointRows = @((Get-TestEndpointData).Rows | ForEach-Object { @{ Category = $_.Category; EndpointUri = $_.EndpointUri; Method = $_.Method; Function = $_.Function; Example = $_.Example } })

    $SpecPath = Join-Path -Path (Join-Path -Path (Get-TestRootPath) -ChildPath 'docs') -ChildPath 'DarkWebID-2.0.json'
    $SpecCases = @()
    if (Test-Path -Path $SpecPath) {
        $Spec = Get-Content -Path $SpecPath -Raw | ConvertFrom-Json
        $SpecCases = @(
            foreach ($Path in $Spec.paths.PSObject.Properties) {
                foreach ($Operation in $Path.Value.PSObject.Properties) {
                    if ($Operation.Name -in 'get', 'post', 'put', 'patch', 'delete') { @{ Method = $Operation.Name.ToUpperInvariant(); EndpointUri = $Path.Name } }
                }
            }
        )
    }

}

BeforeAll {

    $TestsPath = $PSScriptRoot
    while ($TestsPath -and -not (Test-Path -Path (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1'))) { $TestsPath = Split-Path -Path $TestsPath -Parent }
    . (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1')

    Import-TestModule -ModuleName $ModuleName -Version $Version -BuildTarget $BuildTarget
    Add-TestNetworkGuard -ModuleName $ModuleName

    $RootPath   = Get-TestRootPath
    $BaseUri    = 'https://api.example.test'
    $Uuid       = '3f2504e0-4f89-41d3-9a0c-0305e82c3301'
    $DomainId   = '65b37f148ef6d2aa8d03a712'
    $ModulePsd1 = Join-Path -Path (Get-TestModulePath -ModuleName $ModuleName -Version $Version -BuildTarget $BuildTarget) -ChildPath "$ModuleName.psd1"

    Add-DarkWebIDBaseURI -BaseURI $BaseUri
    Add-DarkWebIDAPIKey -UserName 'user@example.com' -ApiKey 'secret-password-1234'

}

AfterAll {
    Remove-TestModule -ModuleName $ModuleName
}

Describe "Testing the [ $BuildTarget ] version of [ $ModuleName ] with [ $PesterTestName ]" {

    BeforeEach {

        # Every request is recorded, a test queues the responses that it needs
        $script:Requests    = [System.Collections.Generic.List[object]]::new()
        $script:Responses   = [System.Collections.Generic.Queue[string]]::new()

        Mock Invoke-WebRequest -ModuleName $ModuleName {
            $script:Requests.Add([PSCustomObject]@{
                Method  = "$Method".ToUpperInvariant()
                Uri     = $Uri.OriginalString
                Body    = if ($Body) { [System.Text.Encoding]::UTF8.GetString($Body) } else { $null }
            })
            $Content = if ($script:Responses.Count) { $script:Responses.Dequeue() } else { '' }
            New-FakeWebResponse -Content $Content
        }

    }

    Context "Network guard" {

        It "Unmocked HTTP requests throw instead of reaching the network" {
            InModuleScope -ModuleName $ModuleName {
                { Invoke-RestMethod -Uri 'https://api.example.test/x' } | Should -Throw '*Unmocked Invoke-RestMethod*'
            }
        }

    }

    Context "Endpoints" {

        It "[ <Function> ] sends [ <Method> <Uri> ]" -ForEach $EndpointCases {
            & $Action | Out-Null

            $script:Requests.Count | Should -Be 1
            $script:Requests[0].Method | Should -Be $Method
            $script:Requests[0].Uri | Should -BeExactly ($BaseUri + $Uri)
            $script:Requests[0].Body | Should -BeExactly $Body
        }

        It "Every public function has an endpoint test" {
            $Tested = @('Get-DarkWebIDOrganization', 'New-DarkWebIDOrganization', 'Set-DarkWebIDOrganization', 'Remove-DarkWebIDOrganization')
            $Tested += @($EndpointCasesFunctions)
            $PublicFunctions = @(Get-ChildItem -Path (Join-Path -Path (Join-Path -Path $RootPath -ChildPath $ModuleName) -ChildPath 'Public') -Filter '*.ps1' -Recurse | ForEach-Object { $_.BaseName })

            $PublicFunctions.Count | Should -Be 25
            foreach ($Function in $PublicFunctions) { $Tested | Should -Contain $Function }
        } -ForEach @{ EndpointCasesFunctions = @($EndpointCases | ForEach-Object { $_.Function }) }

        It "Tests 29 endpoints" -ForEach @{ Count = $EndpointCases.Count } {
            $Count | Should -Be 29
        }

    }

    Context "WhatIf" {

        It "[ <Function> ] sends nothing with -WhatIf" -ForEach $WriteCases {
            $Command = [scriptblock]::Create($Action.ToString().Replace('-Confirm:$false', '-WhatIf'))

            $Command.ToString() | Should -BeLike '*-WhatIf*'
            & $Command | Out-Null

            $script:Requests.Count | Should -Be 0
        }

        It "[ <Function> ] supports ShouldProcess with the confirm impact [ <Impact> ]" -ForEach ($WriteCases | ForEach-Object { @{ Function = $_.Function; Impact = if ($_.Method -eq 'DELETE') { 'High' } else { 'Medium' } } }) {
            $Binding = (Get-Command -Name $Function).ScriptBlock.Attributes | Where-Object { $_ -is [System.Management.Automation.CmdletBindingAttribute] }

            $Binding.SupportsShouldProcess | Should -BeTrue
            $Binding.ConfirmImpact | Should -Be $Impact
        }

    }

    Context "Unwrapping & -Raw" {

        It "[ <Function> ] returns the items & the page with -Raw" -ForEach $ListCases {
            $Content = if ($Version -eq 2)  { '{"data":[{"id":1},{"id":2}],"meta":{"current_page":1,"last_page":1}}' }
                        else                { '{"self":"x","list":[{"id":1},{"id":2}]}' }
            $script:Responses.Enqueue($Content)
            $script:Responses.Enqueue($Content)

            $Items  = @(& $Function @Parameters)
            $Page   = @(& $Function @Parameters -Raw)

            $Items.Count | Should -Be 2
            $Items[1].id | Should -Be 2
            $Page.Count | Should -Be 1
            if ($Version -eq 2) { $Page[0].meta.current_page | Should -Be 1 } else { $Page[0].self | Should -Be 'x' }
        }

        It "[ <Function> ] returns nothing for an empty list" -ForEach $ListCases {
            $script:Responses.Enqueue($(if ($Version -eq 2) { '{"data":[],"meta":{"current_page":1,"last_page":1}}' } else { '{"self":"x","list":[]}' }))

            @(& $Function @Parameters).Count | Should -Be 0
        }

        It "[ <Function> ] returns the inner data object & the response with -Raw" -ForEach $SingleCases {
            $script:Responses.Enqueue('{"data":{"value":7}}')
            $script:Responses.Enqueue('{"data":{"value":7}}')

            (& $Function @Parameters).value | Should -Be 7
            (& $Function @Parameters -Raw).data.value | Should -Be 7
        }

        It "Returns a response without a data property as is" {
            $script:Responses.Enqueue('{"organization_id":123,"clean_bill_email":false}')

            (Get-DarkWebIDOrganizationNotification -OrganizationId 123).organization_id | Should -Be 123
        }

        It "Returns the inner data object of a write request" {
            $script:Responses.Enqueue('{"data":{"id":45,"roles":[1]}}')
            $script:Responses.Enqueue('{"id":"65b37f148ef6d2aa8d03a712","value":"example.com"}')

            (Set-DarkWebIDUser -UserId 45 -Status $true -Confirm:$false).id | Should -Be 45
            (New-DarkWebIDMonitorDomain -OrganizationId 1 -Domain 'example.com' -Confirm:$false).value | Should -Be 'example.com'
        }

        It "Returns nothing for a 204 response" {
            @(Remove-DarkWebIDUser -UserId 45 -Confirm:$false).Count | Should -Be 0
            @(Remove-DarkWebIDOrganization -OrganizationId 1 -Confirm:$false).Count | Should -Be 0
        }

    }

    Context "Paging" {

        It "[ <Function> ] sends the page & limit only when they are defined" -ForEach $ListCases {
            & $Function @Parameters | Out-Null
            & $Function @Parameters -Page 3 -Limit 7 | Out-Null

            $script:Requests[0].Uri | Should -Not -BeLike '*[?]*'
            $script:Requests[1].Uri | Should -BeLike '*[?]limit=7&page=3'
        }

        It "[ <Function> ] returns every item with -AllResults & a limit of 200" -ForEach $ListCases {
            if ($Version -eq 2) {
                $script:Responses.Enqueue('{"data":[{"id":1}],"meta":{"current_page":1,"last_page":2}}')
                $script:Responses.Enqueue('{"data":[{"id":2}],"meta":{"current_page":2,"last_page":2}}')
                $SecondPage = 2
            }
            else {
                $script:Responses.Enqueue('{"list":[{"id":1}],"next":"https://api.example.test/x?page=1"}')
                $script:Responses.Enqueue('{"list":[{"id":2}]}')
                $SecondPage = 1
            }

            $Items = @(& $Function @Parameters -AllResults)

            $Items.id | Should -Be @(1, 2)
            $script:Requests.Count | Should -Be 2
            $script:Requests[0].Uri | Should -BeLike '*[?]limit=200'
            $script:Requests[1].Uri | Should -BeLike "*[?]limit=200&page=$SecondPage"
        }

        It "Uses the defined limit with -AllResults" {
            Get-DarkWebIDOrganization -AllResults -Limit 5 | Out-Null

            $script:Requests[0].Uri | Should -BeExactly "$BaseUri/services/v2/organization?limit=5"
        }

        It "Returns every page response with -AllResults & -Raw" {
            $script:Responses.Enqueue('{"data":[{"id":1}],"meta":{"current_page":1,"last_page":2}}')
            $script:Responses.Enqueue('{"data":[{"id":2}],"meta":{"current_page":2,"last_page":2}}')

            @(Get-DarkWebIDOrganization -AllResults -Raw).meta.current_page | Should -Be @(1, 2)
        }

        It "[ <Function> ] does not accept page [ <Page> ] or limit [ <Limit> ]" -ForEach @(
            @{ Function = 'Get-DarkWebIDOrganization'; Page = 0; Limit = 1 }
            @{ Function = 'Get-DarkWebIDOrganization'; Page = 1; Limit = 201 }
            @{ Function = 'Get-DarkWebIDUser'; Page = -1; Limit = 1 }
            @{ Function = 'Get-DarkWebIDUser'; Page = 0; Limit = 0 }
        ) {
            { & $Function -Page $Page -Limit $Limit } | Should -Throw
            $script:Requests.Count | Should -Be 0
        }

        It "Starts a version 1 list at page 0" {
            Get-DarkWebIDUser -Page 0 | Out-Null

            $script:Requests[0].Uri | Should -BeExactly "$BaseUri/services/user.json?page=0"
        }

        It "Returns every live search result with -AllResults" {
            $script:Responses.Enqueue('{"list":[{"id":1}],"next":"https://api.example.test/services/livesearch.json?page=1"}')
            $script:Responses.Enqueue('{"list":[{"id":2}]}')

            @(Get-DarkWebIDLiveSearch -Search 'user@example.com' -AllResults).id | Should -Be @(1, 2)
            $script:Requests[1].Uri | Should -BeExactly "$BaseUri/services/livesearch.json?page=1&search=user%40example.com"
        }

    }

    Context "Query parameters" {

        It "Sends every filter of the compromises" {
            Get-DarkWebIDCompromise -SearchRecordUuid $Uuid, $Uuid -OrganizationUuid $Uuid -BeginDate ([datetime]'2026-01-02T03:04:05') -EndDate ([datetime]'2026-02-03T00:00:00') -Sort Detected -Direction desc | Out-Null

            $Expected = "$BaseUri/services/compromise.json?beginDate=2026-01-02%2003%3A04%3A05&direction=DESC&endDate=2026-02-03%2000%3A00%3A00&organization%5B%5D=$Uuid&search_record%5B%5D=$Uuid&search_record%5B%5D=$Uuid&sort=detected"
            $script:Requests[0].Uri | Should -BeExactly $Expected
        }

        It "[ <Function> ] sends the sort & the direction" -ForEach @(
            @{ Function = 'Get-DarkWebIDOrganizationSummary'; Sort = 'Title' }
            @{ Function = 'Get-DarkWebIDSupplyChain'; Sort = 'field_industry' }
            @{ Function = 'Get-DarkWebIDUser'; Sort = 'mail' }
        ) {
            & $Function -Sort $Sort -Direction asc | Out-Null

            $script:Requests[0].Uri | Should -BeLike "*?direction=ASC&sort=$($Sort.ToLowerInvariant())"
        }

        It "Does not accept a uuid that is not valid [ <Value> ]" -ForEach @(
            @{ Value = '123' }
            @{ Value = '../compromise' }
            @{ Value = '3f2504e0-4f89-41d3-9a0c-0305e82c3301?x=1' }
        ) {
            { Get-DarkWebIDCompromise -CompromiseUuid $Value } | Should -Throw
            { Get-DarkWebIDCompromise -OrganizationUuid $Value } | Should -Throw
            { Set-DarkWebIDCompromise -CompromiseUuid $Value -RecordStatus New -Confirm:$false } | Should -Throw
            { Get-DarkWebIDUser -UserUuid $Value } | Should -Throw
            $script:Requests.Count | Should -Be 0
        }

    }

    Context "Added properties" {

        BeforeEach {
            $Compromise = '{"uuid":"3f2504e0-4f89-41d3-9a0c-0305e82c3301","occurred":1384207351,"detected":"1450467754"}'
        }

        It "Adds the UTC dates to the compromises of a list" {
            $script:Responses.Enqueue('{"list":[' + $Compromise + ',' + $Compromise + ']}')

            $Result = @(Get-DarkWebIDCompromise)

            $Result.Count | Should -Be 2
            $Result[1].OccurredUtc | Should -Be ([datetime]::new(2013, 11, 11, 22, 2, 31, [System.DateTimeKind]::Utc))
            $Result[1].DetectedUtc.Kind | Should -Be 'Utc'
            $Result[1].occurred | Should -Be 1384207351
        }

        It "Adds the UTC dates to a single compromise" {
            $script:Responses.Enqueue($Compromise)

            (Get-DarkWebIDCompromise -CompromiseUuid $Uuid).DetectedUtc | Should -Be ([datetime]::new(2015, 12, 18, 19, 42, 34, [System.DateTimeKind]::Utc))
        }

        It "Does not add the UTC dates with -Raw" {
            $script:Responses.Enqueue('{"list":[' + $Compromise + ']}')

            (Get-DarkWebIDCompromise -Raw).list[0].PSObject.Properties.Name | Should -Not -Contain 'OccurredUtc'
        }

        It "Decodes the body of the report configuration" {
            $script:Responses.Enqueue('{"organization_id":123,"body":"SGVsbG8sIHlvdXIgcmVwb3J0IGlzIHJlYWR5OiBbbGlua10="}')

            (Get-DarkWebIDReporting -OrganizationId 123).BodyText | Should -BeExactly 'Hello, your report is ready: [link]'
        }

        It "Sets BodyText to null for a body that [ <Name> ]" -ForEach @(
            @{ Name = 'is not base64'; Content = '{"body":"not base64!"}' }
            @{ Name = 'is not UTF-8'; Content = '{"body":"//4="}' }
            @{ Name = 'is missing'; Content = '{"organization_id":123}' }
        ) {
            $script:Responses.Enqueue($Content)

            $Result = Get-DarkWebIDReporting -OrganizationId 123

            $Result.PSObject.Properties.Name | Should -Contain 'BodyText'
            $Result.BodyText | Should -BeNullOrEmpty
        }

        It "Does not add BodyText with -Raw" {
            $script:Responses.Enqueue('{"body":"SGVsbG8="}')

            (Get-DarkWebIDReporting -OrganizationId 123 -Raw).PSObject.Properties.Name | Should -Not -Contain 'BodyText'
        }

        It "Encodes the body of the report configuration as UTF-8" {
            $Text = 'Gr' + [char]0xFC + 'n [link]'

            Set-DarkWebIDReporting -OrganizationId 123 -Recipient 'a@example.com', 'b@example.com' -Subject 'S' -Body $Text -Monthly $false -Quarterly $true -Confirm:$false

            $Data = $script:Requests[0].Body | ConvertFrom-Json
            [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String($Data.body)) | Should -BeExactly $Text
            $Data.recipients | Should -Be @('a@example.com', 'b@example.com')
        }

    }

    Context "ValidateSet mapping" {

        It "Every [ <Parameter> ] value of [ <Function> ] can be converted" -ForEach @(
            @{ Function = 'New-DarkWebIDOrganization'; Parameter = 'Industry'; Type = 'Industry'; Count = 21 }
            @{ Function = 'New-DarkWebIDOrganization'; Parameter = 'EmployeeCount'; Type = 'EmployeeCount'; Count = 5 }
            @{ Function = 'Set-DarkWebIDOrganization'; Parameter = 'Industry'; Type = 'Industry'; Count = 21 }
            @{ Function = 'Set-DarkWebIDOrganization'; Parameter = 'EmployeeCount'; Type = 'EmployeeCount'; Count = 5 }
            @{ Function = 'Set-DarkWebIDOrganizationNotification'; Parameter = 'NotificationPreference'; Type = 'NotificationPreference'; Count = 3 }
            @{ Function = 'Set-DarkWebIDOrganizationNotification'; Parameter = 'NotificationDateFormat'; Type = 'DateFormat'; Count = 2 }
            @{ Function = 'Set-DarkWebIDOrganizationReportingPreference'; Parameter = 'DateFormat'; Type = 'DateFormat'; Count = 2 }
            @{ Function = 'Set-DarkWebIDUserPreference'; Parameter = 'NotificationPreference'; Type = 'NotificationPreference'; Count = 3 }
            @{ Function = 'Set-DarkWebIDUserPreference'; Parameter = 'DateFormat'; Type = 'DateFormat'; Count = 2 }
            @{ Function = 'New-DarkWebIDUser'; Parameter = 'Role'; Type = 'UserRole'; Count = 2 }
            @{ Function = 'Set-DarkWebIDUser'; Parameter = 'Role'; Type = 'UserRole'; Count = 2 }
            @{ Function = 'Set-DarkWebIDCompromise'; Parameter = 'RecordStatus'; Type = 'RecordStatus'; Count = 6 }
        ) {
            $Attribute = (Get-Command -Name $Function).Parameters[$Parameter].Attributes | Where-Object { $_ -is [System.Management.Automation.ValidateSetAttribute] }

            $Values = @($Attribute.ValidValues | ForEach-Object { ConvertTo-DarkWebIDValue -Type $Type -Name $_ })

            $Values | Should -Be @(0..($Count - 1))
        }

    }

    Context "Bodies only hold the defined parameters" {

        It "Does not send a subscription that is not defined" {
            New-DarkWebIDOrganization -Title 'Contoso' -Industry 'Legal' -EmployeeCount '1-10' -Confirm:$false

            $script:Requests[0].Body | Should -BeExactly '{"title":"Contoso","industry":9,"employee_count":0}'
        }

        It "Sends only the updated field of [ <Body> ]" -ForEach @(
            @{ Body = '{"status":true}'; Action = { Set-DarkWebIDOrganization -OrganizationId 1 -Status $true -Confirm:$false } }
            @{ Body = '{"industry":0}'; Action = { Set-DarkWebIDOrganization -OrganizationId 1 -Industry 'Aerospace & Defense' -Confirm:$false } }
            @{ Body = '{"subscriptions":{"supply_chain":true}}'; Action = { Set-DarkWebIDOrganization -OrganizationId 1 -SupplyChain $true -Confirm:$false } }
            @{ Body = '{"status":false}'; Action = { Set-DarkWebIDUser -UserId 1 -Status $false -Confirm:$false } }
            @{ Body = '{"roles":[0]}'; Action = { Set-DarkWebIDUser -UserId 1 -Role Standard -Confirm:$false } }
        ) {
            & $Action | Out-Null

            # ConvertTo-Json of Windows PowerShell writes some characters as unicode escapes
            $script:Requests[0].Body | Should -BeExactly $Body
        }

        It "Sends a privileged role as a single element array" {
            New-DarkWebIDUser -OrganizationId 1 -FirstName 'John' -LastName 'Doe' -Email 'user@example.com' -Role Privileged -Confirm:$false

            $script:Requests[0].Body | Should -BeLike '*"roles":`[1`]*'
        }

        It "Sends only the required values to disable the notifications" {
            Set-DarkWebIDOrganizationNotification -OrganizationId 1 -NotificationPreference Never -CleanBillEmail $false -Confirm:$false

            $script:Requests[0].Body | Should -BeExactly '{"notification_preference":0,"clean_bill_email":false}'
        }

    }

    Context "Client side validation" {

        It "[ <Function> ] throws when there is nothing to update" -ForEach @(
            @{ Function = 'Set-DarkWebIDOrganization'; Parameters = @{ OrganizationId = 1 } }
            @{ Function = 'Set-DarkWebIDUser'; Parameters = @{ UserId = 1 } }
        ) {
            { & $Function @Parameters -Confirm:$false } | Should -Throw '*Nothing to update*'
            $script:Requests.Count | Should -Be 0
        }

        It "Requires [ <Missing> ] for [ <Preference> ] with CleanBillEmail [ <CleanBill> ]" -ForEach @(
            @{ Preference = 'Monthly'; CleanBill = $false; Extra = @{}; Missing = 'NotificationDateFormat, NotificationEmailAddress' }
            @{ Preference = 'DailyAndMonthly'; CleanBill = $false; Extra = @{ NotificationDateFormat = 'M/D/Y' }; Missing = 'NotificationEmailAddress' }
            @{ Preference = 'Monthly'; CleanBill = $false; Extra = @{ NotificationEmailAddress = 'a@example.com' }; Missing = 'NotificationDateFormat' }
            @{ Preference = 'Never'; CleanBill = $true; Extra = @{}; Missing = 'NotificationDateFormat, CleanBillEmailAddress' }
            @{ Preference = 'Never'; CleanBill = $true; Extra = @{ NotificationDateFormat = 'M/D/Y' }; Missing = 'CleanBillEmailAddress' }
        ) {
            { Set-DarkWebIDOrganizationNotification -OrganizationId 1 -NotificationPreference $Preference -CleanBillEmail $CleanBill @Extra -Confirm:$false } | Should -Throw "*$Missing*required*"
            $script:Requests.Count | Should -Be 0
        }

        It "Does not require the notification addresses for a clean bill of health email" {
            Set-DarkWebIDOrganizationNotification -OrganizationId 1 -NotificationPreference Never -CleanBillEmail $true -NotificationDateFormat 'M/D/Y' -CleanBillEmailAddress 'a@example.com' -Confirm:$false

            $script:Requests[0].Body | Should -BeExactly '{"notification_preference":0,"clean_bill_email":true,"notification_date_format":0,"clean_bill_email_addresses":["a@example.com"]}'
        }

        It "Does not accept a title longer than 128 characters" {
            { New-DarkWebIDOrganization -Title ('a' * 129) -Industry 'Legal' -EmployeeCount '1-10' -Confirm:$false } | Should -Throw
            { Set-DarkWebIDOrganization -OrganizationId 1 -Title ('a' * 129) -Confirm:$false } | Should -Throw
            $script:Requests.Count | Should -Be 0
        }

        It "Does not accept the domain [ <Value> ]" -ForEach @(
            @{ Value = 'https://example.com' }
            @{ Value = 'example.com/path' }
            @{ Value = 'user@example.com' }
            @{ Value = 'localhost' }
        ) {
            { New-DarkWebIDMonitorDomain -OrganizationId 1 -Domain $Value -Confirm:$false } | Should -Throw
            $script:Requests.Count | Should -Be 0
        }

        It "Does not accept the domain id [ <Value> ]" -ForEach @(
            @{ Value = '123' }
            @{ Value = '../../user/1' }
            @{ Value = '65b37f148ef6d2aa8d03a71' }
        ) {
            { Remove-DarkWebIDMonitorDomain -OrganizationId 1 -DomainId $Value -Confirm:$false } | Should -Throw
            $script:Requests.Count | Should -Be 0
        }

        It "Does not accept the id 0" {
            { Remove-DarkWebIDOrganization -OrganizationId 0 -Confirm:$false } | Should -Throw
            { Remove-DarkWebIDUser -UserId 0 -Confirm:$false } | Should -Throw
            $script:Requests.Count | Should -Be 0
        }

    }

    Context "Pipeline" {

        BeforeAll {
            $Organization   = [PSCustomObject]@{ id = 5; uuid = '3f2504e0-4f89-41d3-9a0c-0305e82c3301'; title = 'Contoso' }
            $User           = [PSCustomObject]@{ id = 45; uuid = '5c76f1f3-f2a1-47fd-8c8c-c653c3683876'; organization_id = 5 }
            $Domain         = [PSCustomObject]@{ id = '65b37f148ef6d2aa8d03a712'; uuid = 'b382bf1c-32b9-4580-9ede-1f6f19e52311'; value = 'example.com'; organization_id = 5 }
        }

        It "[ <Function> ] takes the organization id of an organization" -ForEach @(
            @{ Function = 'Get-DarkWebIDOrganizationUser'; Uri = '/services/v2/organization/5/user' }
            @{ Function = 'Get-DarkWebIDMonitorDomain'; Uri = '/services/v2/monitor/5/domain' }
            @{ Function = 'Get-DarkWebIDReporting'; Uri = '/services/v2/reporting/5' }
            @{ Function = 'Get-DarkWebIDOrganizationNotification'; Uri = '/services/v2/organization/notification/5' }
            @{ Function = 'Get-DarkWebIDOrganizationReportingPreference'; Uri = '/services/v2/organization/reporting-preferences/5' }
        ) {
            $Organization | & $Function | Out-Null
            5 | & $Function | Out-Null
            $User | & $Function | Out-Null

            $script:Requests.Uri | Should -Be @("$BaseUri$Uri", "$BaseUri$Uri", "$BaseUri$Uri")
        }

        It "Takes the organization_id before the id of a user object" {
            $User | Get-DarkWebIDOrganizationUser | Out-Null

            $script:Requests[0].Uri | Should -BeExactly "$BaseUri/services/v2/organization/5/user"
        }

        It "Takes the user_id before the id of an object" {
            [PSCustomObject]@{ id = 1; user_id = 45 } | Get-DarkWebIDUserPreference | Out-Null
            $User | Get-DarkWebIDUserPreference | Out-Null

            $script:Requests.Uri | Should -Be @("$BaseUri/services/v2/user/45/preferences", "$BaseUri/services/v2/user/45/preferences")
        }

        It "Sends one request per object" {
            @($Organization, [PSCustomObject]@{ id = 6 }) | Get-DarkWebIDOrganizationUser | Out-Null

            $script:Requests.Uri | Should -Be @("$BaseUri/services/v2/organization/5/user", "$BaseUri/services/v2/organization/6/user")
        }

        It "[ <Function> ] takes the uuid of an object" -ForEach @(
            @{ Function = 'Get-DarkWebIDCompromise'; Path = 'compromise' }
            @{ Function = 'Get-DarkWebIDOrganizationSummary'; Path = 'organization' }
            @{ Function = 'Get-DarkWebIDSupplyChain'; Path = 'supplychain' }
            @{ Function = 'Get-DarkWebIDUser'; Path = 'user' }
        ) {
            $Organization | & $Function | Out-Null

            $script:Requests[0].Uri | Should -BeExactly "$BaseUri/services/$Path/$($Organization.uuid).json"
        }

        It "Takes the uuid of an object to set the compromise status" {
            $Organization | Set-DarkWebIDCompromise -RecordStatus New -Confirm:$false

            $script:Requests[0].Uri | Should -BeExactly "$BaseUri/services/compromise/$($Organization.uuid)"
        }

        It "Takes the unambiguous ids for write requests" {
            [PSCustomObject]@{ user_id = 45 } | Set-DarkWebIDUser -Status $false -Confirm:$false
            [PSCustomObject]@{ organization_id = 5 } | Set-DarkWebIDOrganization -Status $false -Confirm:$false
            $User | New-DarkWebIDMonitorDomain -Domain 'example.com' -Confirm:$false

            $script:Requests.Uri | Should -Be @("$BaseUri/services/v2/user/45", "$BaseUri/services/v2/organization/5", "$BaseUri/services/v2/monitor/5/domain")
        }

        It "[ <Function> ] never takes the id property of an object" -ForEach @(
            @{ Function = 'Set-DarkWebIDOrganization'; Parameters = @{ Status = $false } }
            @{ Function = 'Set-DarkWebIDOrganizationNotification'; Parameters = @{ NotificationPreference = 'Never'; CleanBillEmail = $false } }
            @{ Function = 'Set-DarkWebIDOrganizationReportingPreference'; Parameters = @{ DateFormat = 'M/D/Y'; ExecutiveSummary = $true; BenchmarkAverages = $true; Monitoring = $true; OrganizationalCompromises = $true; Breaches = $true; DarkWebBenefits = $true } }
            @{ Function = 'Set-DarkWebIDReporting'; Parameters = @{ Recipient = 'a@example.com'; Subject = 'S'; Body = 'B'; Monthly = $true; Quarterly = $true } }
            @{ Function = 'New-DarkWebIDUser'; Parameters = @{ FirstName = 'A'; LastName = 'B'; Email = 'a@example.com' } }
            @{ Function = 'New-DarkWebIDMonitorDomain'; Parameters = @{ Domain = 'example.com' } }
            @{ Function = 'Set-DarkWebIDUser'; Parameters = @{ Status = $false } }
            @{ Function = 'Set-DarkWebIDUserPreference'; Parameters = @{ NotificationPreference = 'Never'; DateFormat = 'M/D/Y' } }
        ) {
            $Failure = $null
            try { [PSCustomObject]@{ id = 5 } | & $Function @Parameters -Confirm:$false -ErrorAction Stop }
            catch { $Failure = $_ }

            $Failure | Should -Not -BeNullOrEmpty
            $script:Requests.Count | Should -Be 0
        }

        It "Write functions only take ids from the pipeline by an unambiguous property name" {
            $Allowed = 'OrganizationId', 'UserId', 'CompromiseUuid', 'DomainId'
            $Functions = @((Get-Module -Name $ModuleName).ExportedFunctions.Keys | Where-Object { $_ -match '^(New|Set|Remove)-DarkWebID' -and $_ -notmatch 'APIKey|BaseURI|ModuleSettings' })

            $Functions.Count | Should -Be 13
            foreach ($Function in $Functions) {
                foreach ($Parameter in (Get-Command -Name $Function).Parameters.Values) {

                    $FromPipeline   = @($Parameter.Attributes | Where-Object { $_ -is [System.Management.Automation.ParameterAttribute] -and $_.ValueFromPipeline })
                    $ByName         = @($Parameter.Attributes | Where-Object { $_ -is [System.Management.Automation.ParameterAttribute] -and $_.ValueFromPipelineByPropertyName })

                    $FromPipeline.Count | Should -Be 0 -Because "[ $Function -$($Parameter.Name) ] must not take values from the pipeline"

                    if ($ByName) {
                        $Parameter.Name | Should -BeIn $Allowed
                        if ($Parameter.Name -ne 'DomainId') { $Parameter.Aliases | Should -Not -Contain 'id' -Because "[ $Function -$($Parameter.Name) ]" }
                    }

                }
            }
        }

        It "[ <Function> ] takes nothing from the pipeline" -ForEach @(
            @{ Function = 'Remove-DarkWebIDOrganization' }
            @{ Function = 'Remove-DarkWebIDUser' }
        ) {
            foreach ($Parameter in (Get-Command -Name $Function).Parameters.Values) {
                $Binding = @($Parameter.Attributes | Where-Object { $_ -is [System.Management.Automation.ParameterAttribute] -and ($_.ValueFromPipeline -or $_.ValueFromPipelineByPropertyName) })
                $Binding.Count | Should -Be 0
            }
        }

        It "Never sends a request when a [ <Type> ] object is piped into [ <Function> ]" -ForEach @(
            @{ Function = 'Remove-DarkWebIDOrganization'; Type = 'organization' }
            @{ Function = 'Remove-DarkWebIDOrganization'; Type = 'user' }
            @{ Function = 'Remove-DarkWebIDUser'; Type = 'organization' }
            @{ Function = 'Remove-DarkWebIDUser'; Type = 'user' }
        ) {
            # A runspace without a host can not prompt for the missing mandatory id, so this never waits for input
            $Object = if ($Type -eq 'user') { $User } else { $Organization }
            $PowerShell = [System.Management.Automation.PowerShell]::Create()
            try {
                $null = $PowerShell.AddScript({
                    param ($ModulePsd1, $Function, $Object)

                    Import-Module -Name $ModulePsd1 -Force
                    # The reserved top level domain .invalid never resolves, nothing can reach Dark Web ID
                    Add-DarkWebIDBaseURI -BaseURI 'https://api.invalid'
                    Add-DarkWebIDAPIKey -UserName 'user@example.com' -ApiKey 'secret-password-1234'

                    $Failed = $false
                    try { $Object | & $Function -Confirm:$false -ErrorAction Stop }
                    catch { $Failed = $true }

                    [PSCustomObject]@{
                        Failed  = $Failed
                        Sent    = [bool](Get-Variable -Name 'Invoke_DarkWebIDRequest_Parameters' -Scope Global -ErrorAction SilentlyContinue)
                    }
                }).AddArgument($ModulePsd1).AddArgument($Function).AddArgument($Object)

                $Result = @($PowerShell.Invoke())[-1]
            }
            finally { $PowerShell.Dispose() }

            $Result.Failed | Should -BeTrue
            $Result.Sent | Should -BeFalse
        }

        It "Removes a domain monitor that is piped in" {
            $Domain | Remove-DarkWebIDMonitorDomain -Confirm:$false

            $script:Requests.Count | Should -Be 1
            $script:Requests[0].Method | Should -Be 'DELETE'
            $script:Requests[0].Uri | Should -BeExactly "$BaseUri/services/v2/monitor/5/domain/65b37f148ef6d2aa8d03a712"
        }

        It "Never removes a domain monitor for a piped [ <Type> ] object" -ForEach @(
            @{ Type = 'organization' }
            @{ Type = 'user' }
        ) {
            $Object = if ($Type -eq 'user') { $User } else { $Organization }

            try { $Object | Remove-DarkWebIDMonitorDomain -Confirm:$false -ErrorAction Stop } catch { Write-Verbose "$_" }

            $script:Requests.Count | Should -Be 0
        }

    }

    Context "Help & aliases" {

        It "[ <Function> ] has its alias, help link, & category" -ForEach $PublicCases {
            $Alias = $Function -replace '-DarkWebID', '-DWI'
            (Get-Alias -Name $Alias).ResolvedCommand.Name | Should -Be $Function

            $Help = Get-Help -Name $Function -Full
            @($Help.relatedLinks.navigationLink.uri) | Should -Be "https://celerium.github.io/Celerium.DarkWebID/site/$Category/$Function.html"
        }

        It "[ <Function> ] lists its endpoints in the notes" -ForEach ($PublicCases | ForEach-Object { $Name = $_.Function; @{ Function = $Name; Cases = @($EndpointCases | Where-Object { $_.Function -eq $Name }) } }) {
            $Notes = (Get-Help -Name $Function -Full).alertSet.alert.text -join "`n"

            @([regex]::Matches($Notes, '(?m)^\s*Endpoint : (GET|POST|PUT|PATCH|DELETE) /services/\S+\s*$')).Count | Should -Be $Cases.Count
        }

    }

    Context "Endpoint tracking" {

        It "[ <Function> ] of [ <EndpointUri> ] exists in the module" -ForEach $EndpointRows {
            (Get-Module -Name $ModuleName).ExportedFunctions.Keys | Should -Contain $Function
        }

        It "The example [ <Example> ] of [ <Function> ] exists" -ForEach ($EndpointRows | Where-Object { $_.Example -and $_.Example -ne 'N/A' }) {
            Join-Path -Path (Join-Path -Path $RootPath -ChildPath 'examples') -ChildPath "$Example.ps1" | Should -Exist
        }

        It "Every public function is tracked in the endpoints.csv file" {
            $Tracked = @((Get-TestEndpointData).Rows.Function)
            $PublicFunctions = Get-ChildItem -Path (Join-Path -Path (Join-Path -Path $RootPath -ChildPath $ModuleName) -ChildPath 'Public') -Filter '*.ps1' -Recurse | ForEach-Object { $_.BaseName }

            foreach ($Function in $PublicFunctions) { $Tracked | Should -Contain $Function }
        }

        It "The API specification exists with 29 operations" -ForEach @{ Count = $SpecCases.Count } {
            $Count | Should -Be 29
        }

        It "[ <Method> <EndpointUri> ] of the specification is tracked with an existing function" -ForEach $SpecCases {
            $Rows = @((Get-TestEndpointData).Public | Where-Object { $_.Method -eq $Method -and $_.EndpointUri -eq $EndpointUri })

            $Rows.Count | Should -Be 1
            (Get-Module -Name $ModuleName).ExportedFunctions.Keys | Should -Contain $Rows[0].Function
        }

        It "Every tracked endpoint is part of the specification" -ForEach @{ Operations = @($SpecCases | ForEach-Object { "$($_.Method) $($_.EndpointUri)" }) } {
            $Tracked = @((Get-TestEndpointData).Public | ForEach-Object { "$($_.Method) $($_.EndpointUri)" })

            @($Tracked | Where-Object { $_ -notin $Operations }) | Should -BeNullOrEmpty
        }

    }

}
