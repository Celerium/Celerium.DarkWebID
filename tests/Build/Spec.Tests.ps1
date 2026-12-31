<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: Spec.Tests.ps1
    Type: PowerShell

        AUTHOR:  David Schulte
        DATE:    2026-12-30
        EMAIL:   celerium@Celerium.org

.SYNOPSIS
    Pester tests for the API spec scripts of the build folder

.DESCRIPTION
    Pester tests for the build\ConvertTo-DarkWebIDSpecJson.ps1, build\Get-DarkWebIDSpec.ps1, &
    build\Compare-DarkWebIDSpec.ps1 scripts

    The scripts are copied to a minimal repository in the TestDrive, so the files of the repository are
    never changed. No network access is needed, the downloads are mocked

.PARAMETER ModuleName
    The name of the local module

    Default value: Celerium.DarkWebID

.PARAMETER Version
    The version of the local module (not used, accepted so that every test file can be run with the same parameters)

.PARAMETER BuildTarget
    Which version of the module to run tests against (not used)

.EXAMPLE
    Invoke-Pester -Path .\tests\Build\Spec.Tests.ps1 -Output Detailed

    Runs the tests & shows detailed results

.INPUTS
    N/A

.OUTPUTS
    N/A

.LINK
    https://celerium.org

#>

#Requires -Version 5.1
#Requires -Modules @{ ModuleName='Pester'; ModuleVersion='6.0.0' }

[Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseDeclaredVarsMoreThanAssignments', '', Justification = 'Pester shares the variables of BeforeAll & BeforeEach with the tests')]
[Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSReviewUnusedParameter', '', Justification = 'Accepted so that every test file can be run with the same parameters')]
[CmdletBinding()]
param (
    [Parameter(Mandatory = $false)]
    [ValidateNotNullOrEmpty()]
    [string]$ModuleName = 'Celerium.DarkWebID',

    [Parameter(Mandatory = $false)]
    [string]$Version,

    [Parameter(Mandatory = $false)]
    [string]$BuildTarget
)

BeforeDiscovery {

    $PesterTestName = (Get-Item -Path $PSCommandPath).Name

    $UnsupportedCase = @(
        @{ Description = 'a function call';        Value = 'getTitle()' }
        @{ Description = 'string concatenation';   Value = '"a" + "b"' }
        @{ Description = 'a template string';      Value = '`a`' }
        @{ Description = 'a variable';             Value = 'window' }
        @{ Description = 'undefined';              Value = 'undefined' }
        @{ Description = 'a hexadecimal number';   Value = '0x1F' }
        @{ Description = 'a regular expression';   Value = '/abc/' }
        @{ Description = 'an array hole';          Value = '[1,,2]' }
        @{ Description = 'a method call';          Value = '["a"].join("")' }
        @{ Description = 'an octal escape';        Value = '"\1"' }
    )

    $ApiPageCase = @(
        @{ Value = 'https://secure.darkwebid.com/api' }
        @{ Value = 'https://secure.darkwebid.com/api#/' }
        @{ Value = 'https://secure.darkwebid.com/api/' }
    )

}

BeforeAll {

    $RepoPath = $PSScriptRoot
    while ($RepoPath -and -not (Test-Path -Path (Join-Path -Path (Join-Path -Path $RepoPath -ChildPath 'build') -ChildPath 'ConvertTo-DarkWebIDSpecJson.ps1'))) { $RepoPath = Split-Path -Path $RepoPath -Parent }

    $SourceBuildPath = Join-Path -Path $RepoPath -ChildPath 'build'
    . (Join-Path -Path $SourceBuildPath -ChildPath 'ConvertTo-DarkWebIDSpecJson.ps1')

    $DocUri     = 'https://secure.darkwebid.com/sites/all/modules/custom/darkweb_ws/doc.js'
    $Utf8NoBom  = [System.Text.UTF8Encoding]::new($false)

    # A small version of the doc.js file of the API viewer
    $DocJs = @'
"use strict";
(function ($) {
  // A comment with a { brace & spec: {
  var swaggerUi = new SwaggerUi({
    url: "",
    validatorUrl: null,
    supportedSubmitMethods: [],
    spec: {
      info: { title: "", version: "2.0" },
      basePath: "/",
      paths: {
        "/services/organization.json": {
          get: { summary: "List organizations", parameters: [ { name: "page", in: "query", default: 0 }, ], },
        },
      },
      definitions: {
        User: { type: "object", properties: { mail: { type: "string" } } },
      },
      /* The version of the viewer */
      swagger: "1.0"
    },
    onComplete: function() { window._ = _v4; },
  });
})(jQuery);
'@

    function Get-DocText {
        # A doc.js file with the value as the only property of the spec
        param ([string]$Value)
        return "new SwaggerUi({ spec: { value: $Value } });"
    }

    function ConvertTo-TestSpec {
        param ([string]$Text)
        return ConvertTo-DarkWebIDSpecJson -Text $Text -Source 'test.js'
    }

    function Initialize-TestRepository {
        # A minimal repository with a copy of the spec scripts
        $Root       = Join-Path -Path $TestDrive -ChildPath ([guid]::NewGuid().ToString('N'))
        $BuildPath  = Join-Path -Path $Root -ChildPath 'build'

        foreach ($Path in $BuildPath, (Join-Path -Path $Root -ChildPath 'docs')) { $null = New-Item -Path $Path -ItemType Directory -Force }

        foreach ($Name in 'ConvertTo-DarkWebIDSpecJson.ps1', 'Get-DarkWebIDSpec.ps1', 'Compare-DarkWebIDSpec.ps1') {
            Copy-Item -Path (Join-Path -Path $SourceBuildPath -ChildPath $Name) -Destination $BuildPath
        }

        return $Root
    }

    function Write-TestFile {
        param ([string]$Name, [string]$Text)

        $Path = Join-Path -Path $TestDrive -ChildPath $Name
        [System.IO.File]::WriteAllText($Path, $Text, $Utf8NoBom)
        return $Path
    }

    function Get-TestResponse {
        param ([string]$Text)
        return [PSCustomObject]@{ RawContentStream = [System.IO.MemoryStream]::new($Utf8NoBom.GetBytes($Text)) }
    }

}

Describe "Testing the [ ConvertTo-DarkWebIDSpecJson ] function with [ $PesterTestName ]" -Tag @('build') {

    Context "Conversion" {

        It "Writes JSON with an indent of 2 spaces, LF line endings, & a final new line" {
            $Expected = @(
                '{'
                '  "host": "secure.darkwebid.com",'
                '  "value": {'
                '    "list": ['
                '      1,'
                '      -2.5,'
                '      1e+3,'
                '      true,'
                '      false,'
                '      null'
                '    ],'
                '    "object": {},'
                '    "array": []'
                '  }'
                '}'
                ''
            ) -join "`n"

            ConvertTo-TestSpec -Text (Get-DocText -Value '{ list: [1, -2.5, 1e+3, true, false, null], object: {}, array: [] }') | Should -BeExactly $Expected
        }

        It "Reads double & single quoted strings with escapes" {
            $Text = Get-DocText -Value '[ "say \"hi\"", ''it\''s "quoted"'', "tab\there\nnew", "\u0041\x42\u{43}\/", "back\\slash" ]'

            $Value = (ConvertTo-TestSpec -Text $Text | ConvertFrom-Json).value

            $Value[0] | Should -BeExactly 'say "hi"'
            $Value[1] | Should -BeExactly 'it''s "quoted"'
            $Value[2] | Should -BeExactly "tab`there`nnew"
            $Value[3] | Should -BeExactly 'ABC/'
            $Value[4] | Should -BeExactly 'back\slash'
        }

        It "Keeps non ASCII characters & escapes control characters" {
            $Character = [string][char]0x00E9 + [char]::ConvertFromUtf32(0x1F600)

            $Json = ConvertTo-TestSpec -Text (Get-DocText -Value ('"' + $Character + '\u0001"'))

            $Json.Contains('"' + $Character + '\u0001"') | Should -BeTrue
        }

        It "Allows unquoted keys, trailing commas, & comments" {
            $Text = Get-DocText -Value "{ // line`n default: 1, `$ref: `"a // not a comment`", /* block */ in: [1,], `"200`": {}, }, // end`n"

            $Value = (ConvertTo-TestSpec -Text $Text | ConvertFrom-Json).value

            @($Value.PSObject.Properties.Name) -join ',' | Should -BeExactly 'default,$ref,in,200'
            $Value.'$ref' | Should -BeExactly 'a // not a comment'
        }

        It "Keeps the order of the properties" {
            $Json = ConvertTo-TestSpec -Text (Get-DocText -Value '{ zulu: 1, alpha: 2, Alpha: 3 }')

            $Json | Should -Match '(?s)"zulu".*"alpha".*"Alpha"'
        }

        It "Does not execute the text" {
            $Json = ConvertTo-TestSpec -Text (Get-DocText -Value '"$(throw ''executed'')"')

            $Json.Contains('$(throw ''executed'')') | Should -BeTrue
        }

    }

    Context "Normalisations" {

        It "Changes swagger 1.0 to 2.0, names the spec, & adds the host after info" {
            $Spec = ConvertTo-TestSpec -Text $DocJs | ConvertFrom-Json

            $Spec.swagger | Should -BeExactly '2.0'
            $Spec.info.title | Should -BeExactly 'Dark Web ID'
            $Spec.host | Should -BeExactly 'secure.darkwebid.com'
            @($Spec.PSObject.Properties.Name) -join ',' | Should -BeExactly 'info,host,basePath,paths,definitions,swagger'
        }

        It "Does not change a title, host, or version that is set" {
            $Text = 'new SwaggerUi({ spec: { swagger: "2.1", host: "example.com", info: { title: "Other" } } });'

            $Spec = ConvertTo-TestSpec -Text $Text | ConvertFrom-Json

            $Spec.swagger | Should -BeExactly '2.1'
            $Spec.host | Should -BeExactly 'example.com'
            $Spec.info.title | Should -BeExactly 'Other'
        }

        It "Returns a JSON spec with only LF line endings" {
            $Text = "{`r`n    `"swagger`": `"1.0`",`r`n    `"info`": { `"title`": `"`" }`r`n}`r`n"

            ConvertTo-TestSpec -Text $Text | Should -BeExactly $Text.Replace("`r`n", "`n")
        }

    }

    Context "Errors" {

        It "Throws for <Description> with the position & a snippet" -ForEach $UnsupportedCase {
            { ConvertTo-TestSpec -Text (Get-DocText -Value $Value) } | Should -Throw -ExpectedMessage '*can not be converted*at position*line*column*near*'
        }

        It "Throws for a duplicate key" {
            { ConvertTo-TestSpec -Text (Get-DocText -Value '{ a: 1, "a": 2 }') } | Should -Throw -ExpectedMessage '*duplicate key*'
        }

        It "Throws for a spec that is not complete" {
            { ConvertTo-TestSpec -Text 'new SwaggerUi({ spec: { info: {' } | Should -Throw -ExpectedMessage '*ends before the spec is complete*'
        }

        It "Throws for an HTML page such as the login page" {
            { ConvertTo-TestSpec -Text "<!DOCTYPE html>`n<html><body>Log in</body></html>" } | Should -Throw -ExpectedMessage '*is an HTML page*'
        }

        It "Throws when SwaggerUi is not found" {
            { ConvertTo-TestSpec -Text 'var spec = {};' } | Should -Throw -ExpectedMessage '*SwaggerUi*was not found*'
        }

        It "Throws when SwaggerUi does not have a spec" {
            { ConvertTo-TestSpec -Text 'new SwaggerUi({ url: "spec: {}" }); var other = { spec: {} };' } | Should -Throw -ExpectedMessage '*property of*was not found*'
        }

        It "Throws for a file that is not valid JSON" {
            { ConvertTo-TestSpec -Text '{ "a": ' } | Should -Throw -ExpectedMessage '*is not valid JSON*'
        }

    }

}

Describe "Testing the [ Get-DarkWebIDSpec ] script with [ $PesterTestName ]" -Tag @('build') {

    BeforeEach {
        $Root       = Initialize-TestRepository
        $GetSpec    = Join-Path -Path (Join-Path -Path $Root -ChildPath 'build') -ChildPath 'Get-DarkWebIDSpec.ps1'
        $DocsPath   = Join-Path -Path $Root -ChildPath 'docs'
        $SpecPath   = Join-Path -Path $DocsPath -ChildPath 'DarkWebID-2.0.json'
        $Archive    = Join-Path -Path (Join-Path -Path $Root -ChildPath 'build') -ChildPath 'Archive'
        $DocPath    = Write-TestFile -Name 'doc.js' -Text $DocJs
    }

    It "Saves the spec as DarkWebID-<version>.json in the docs folder" {
        $Result = & $GetSpec -ReferencePath $DocPath

        $Result.Status | Should -Be 'Created'
        $Result.Path | Should -Be $SpecPath
        $Result.Version | Should -Be '2.0'
        $Result.Endpoints | Should -Be 1
        [System.IO.File]::ReadAllText($SpecPath) | Should -BeExactly (ConvertTo-TestSpec -Text $DocJs)
        $Archive | Should -Not -Exist
    }

    It "Does not change an identical spec" {
        $null = & $GetSpec -ReferencePath $DocPath

        (& $GetSpec -ReferencePath $DocPath).Status | Should -Be 'Unchanged'
        $Archive | Should -Not -Exist
    }

    It "Archives the existing file before it is replaced" {
        [System.IO.File]::WriteAllText($SpecPath, 'previous', $Utf8NoBom)

        $Result = & $GetSpec -ReferencePath $DocPath

        $Result.Status | Should -Be 'Replaced'
        [System.IO.File]::ReadAllText($Result.ArchivePath) | Should -BeExactly 'previous'
        $Result.ArchivePath | Should -BeLike (Join-Path -Path $Archive -ChildPath '*')
        [System.IO.File]::ReadAllText($SpecPath) | Should -BeExactly (ConvertTo-TestSpec -Text $DocJs)
    }

    It "Does not write any file with -WhatIf" {
        $null = & $GetSpec -ReferencePath $DocPath -WhatIf
        $SpecPath | Should -Not -Exist

        [System.IO.File]::WriteAllText($SpecPath, 'previous', $Utf8NoBom)
        $null = & $GetSpec -ReferencePath $DocPath -WhatIf

        [System.IO.File]::ReadAllText($SpecPath) | Should -BeExactly 'previous'
        $Archive | Should -Not -Exist
    }

    It "Downloads the doc.js file without credentials by default" {
        Mock Invoke-WebRequest { Get-TestResponse -Text $DocJs }

        $Result = & $GetSpec

        $Result.Source | Should -Be $DocUri
        Should -Invoke -CommandName Invoke-WebRequest -Times 1 -Exactly -ParameterFilter { "$Uri" -eq $DocUri -and -not $Headers -and -not $Credential }
    }

    It "Downloads the doc.js file for the url <Value>" -ForEach $ApiPageCase {
        Mock Invoke-WebRequest { Get-TestResponse -Text $DocJs }

        $null = & $GetSpec -Uri $Value

        Should -Invoke -CommandName Invoke-WebRequest -Times 1 -Exactly -ParameterFilter { "$Uri" -eq $DocUri }
    }

    It "Does not save a login page" {
        Mock Invoke-WebRequest { Get-TestResponse -Text '<!DOCTYPE html><html></html>' }

        { & $GetSpec } | Should -Throw -ExpectedMessage '*is an HTML page*'
        @(Get-ChildItem -Path $DocsPath).Count | Should -Be 0
    }

    It "Does not save JSON that is not an API spec" {
        $OtherPath = Write-TestFile -Name 'other.json' -Text '{ "name": "value" }'

        { & $GetSpec -ReferencePath $OtherPath } | Should -Throw -ExpectedMessage '*is not an OpenAPI spec*'
        @(Get-ChildItem -Path $DocsPath).Count | Should -Be 0
    }

}

Describe "Testing the [ Compare-DarkWebIDSpec ] script with [ $PesterTestName ]" -Tag @('build') {

    BeforeEach {
        $Root           = Initialize-TestRepository
        $CompareSpec    = Join-Path -Path (Join-Path -Path $Root -ChildPath 'build') -ChildPath 'Compare-DarkWebIDSpec.ps1'
        $SpecPath       = Join-Path -Path (Join-Path -Path $Root -ChildPath 'docs') -ChildPath 'DarkWebID-2.0.json'
        $Archive        = Join-Path -Path (Join-Path -Path $Root -ChildPath 'build') -ChildPath 'Archive'
        $DocPath        = Write-TestFile -Name 'doc.js' -Text $DocJs
        [System.IO.File]::WriteAllText($SpecPath, (ConvertTo-TestSpec -Text $DocJs), $Utf8NoBom)

        # An added endpoint & a changed definition
        $ChangedJs = $DocJs.Replace('paths: {', 'paths: { "/services/user.json": { get: {} },').Replace('mail: { type: "string" }', 'mail: { type: "integer" }')
        $ChangedPath = Write-TestFile -Name 'changed.js' -Text $ChangedJs
    }

    It "Reports a new download as identical" {
        $Result = & $CompareSpec -ReferencePath $DocPath

        $Result.Identical | Should -BeTrue
        $Result.LocalPath | Should -Be $SpecPath
        @($Result.Changes).Count | Should -Be 0
    }

    It "Reports a local spec with CRLF line endings as identical" {
        [System.IO.File]::WriteAllText($SpecPath, [System.IO.File]::ReadAllText($SpecPath).Replace("`n", "`r`n"), $Utf8NoBom)

        (& $CompareSpec -ReferencePath $DocPath).Identical | Should -BeTrue
    }

    It "Compares with the online doc.js file" {
        Mock Invoke-WebRequest { Get-TestResponse -Text $DocJs }

        $Result = & $CompareSpec -Uri 'https://secure.darkwebid.com/api#/'

        $Result.Identical | Should -BeTrue
        Should -Invoke -CommandName Invoke-WebRequest -Times 1 -Exactly -ParameterFilter { "$Uri" -eq $DocUri -and -not $Headers -and -not $Credential }
    }

    It "Reports an added endpoint & a changed definition" {
        $Result = & $CompareSpec -ReferencePath $ChangedPath

        $Result.Identical | Should -BeFalse
        $Result.AddedEndpoints | Should -Be 'GET /services/user.json'
        @($Result.RemovedEndpoints).Count | Should -Be 0
        $Result.ChangedSchemas | Should -Be 'definitions/User'
        @($Result.Changes | Where-Object { $_.Category -eq 'Added' }).Count | Should -Be 1
        $Modified = @($Result.Changes | Where-Object { $_.Category -eq 'Modified' })
        $Modified.Count | Should -Be 1
        $Modified[0].Area | Should -BeExactly 'Schema `User`'
        $Modified[0].Path | Should -BeExactly '$.definitions.User.properties.mail.type'
    }

    It "Reports a removed definition" {
        $RemovedPath = Write-TestFile -Name 'removed.js' -Text $DocJs.Replace('User: { type: "object", properties: { mail: { type: "string" } } },', '')

        $Result = & $CompareSpec -ReferencePath $RemovedPath

        $Result.RemovedSchemas | Should -Be 'definitions/User'
        @($Result.Changes)[0].Category | Should -Be 'Removed'
        @($Result.Changes)[0].Description | Should -BeExactly 'Schema `User` removed (type: object)'
    }

    It "Throws with -FailOnDifference when the specs are different" {
        { & $CompareSpec -ReferencePath $ChangedPath -FailOnDifference } | Should -Throw -ExpectedMessage '*is different from*'
        { & $CompareSpec -ReferencePath $DocPath -FailOnDifference } | Should -Not -Throw
    }

    It "Writes the report & appends the summary" {
        $ReportPath     = Join-Path -Path $Root -ChildPath 'report.md'
        $SummaryPath    = Join-Path -Path $Root -ChildPath 'summary.md'
        [System.IO.File]::WriteAllText($SummaryPath, "before`n", $Utf8NoBom)

        $null = & $CompareSpec -ReferencePath $ChangedPath -ReportPath $ReportPath -SummaryPath $SummaryPath

        $Report = [System.IO.File]::ReadAllText($ReportPath)
        $Report | Should -BeLike '## Dark Web ID API spec comparison*'
        $Report.Contains('/services/user.json') | Should -BeTrue
        $Report.Contains('./build/Get-DarkWebIDSpec.ps1') | Should -BeTrue
        [System.IO.File]::ReadAllText($SummaryPath) | Should -BeExactly ("before`n" + $Report)
    }

    It "Does not change the local spec without -UpdateLocal" {
        $Before = [System.IO.File]::ReadAllText($SpecPath)

        $Result = & $CompareSpec -ReferencePath $ChangedPath

        $Result.Updated | Should -BeFalse
        [System.IO.File]::ReadAllText($SpecPath) | Should -BeExactly $Before
        $Archive | Should -Not -Exist
    }

    It "Saves the new spec & archives the old one with -UpdateLocal" {
        $Before = [System.IO.File]::ReadAllText($SpecPath)

        $Result = & $CompareSpec -ReferencePath $ChangedPath -UpdateLocal

        $Result.Updated | Should -BeTrue
        [System.IO.File]::ReadAllText($Result.ArchivePath) | Should -BeExactly $Before
        [System.IO.File]::ReadAllText($SpecPath) | Should -BeExactly (ConvertTo-TestSpec -Text $ChangedJs)
    }

}
