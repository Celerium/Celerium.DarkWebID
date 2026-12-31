<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: Get-DarkWebIDSpec.ps1
    Type: PowerShell

        AUTHOR:  David Schulte
        DATE:    2026-12-30
        EMAIL:   celerium@Celerium.org

    TODO:

.SYNOPSIS
    Downloads the latest online Dark Web ID OpenAPI spec to the docs folder

.DESCRIPTION
    The Get-DarkWebIDSpec.ps1 script downloads the OpenAPI spec of the Dark Web ID API
    (https://secure.darkwebid.com/api#/) and saves it to the docs folder with the following
    naming convention:

        {product}-{version}.json

    The product is DarkWebID & the version is the info.version value of the spec, such as DarkWebID-2.0.json

    The API page needs a login, the spec that it shows is a JavaScript object in the public doc.js file of
    the page, so that file is downloaded & no credentials are used. ConvertTo-DarkWebIDSpecJson.ps1 converts
    it to JSON without executing it. A spec that already is JSON is saved as is, only CRLF line endings are
    changed to LF

    The script never overwrites a different file without keeping it. When a file with the same
    name already exists & is different, the existing file is copied to build\Archive\<date> first.
    When the existing file is identical nothing is changed

    The Compare-DarkWebIDSpec.ps1 script uses the newest spec (highest version) in the docs folder.
    The functions of the module are hand written, so after a download review the changes & update the
    functions, docs\endpoints.csv, & the tests (New-Command.ps1 scaffolds a new function)

    The script works on Windows PowerShell 5.1, PowerShell 7+, Linux, & macOS. The saved JSON file is
    identical on all of them

.PARAMETER Uri
    Url of the online OpenAPI spec, the doc.js file of the API viewer or a JSON spec

    A https://secure.darkwebid.com/api (or /api#/) url is changed to the url of the doc.js file

    Default value: https://secure.darkwebid.com/sites/all/modules/custom/darkweb_ws/doc.js

.PARAMETER ReferencePath
    Uses a local spec file (doc.js or JSON) instead of downloading one, helpful for testing or offline use

.PARAMETER Product
    The product name used in the file name

    Default value: DarkWebID

.PARAMETER OutputPath
    The folder to save the spec in

    Default value: the docs folder of the repository

.EXAMPLE
    .\Get-DarkWebIDSpec.ps1

    Downloads the online spec & saves it as docs\DarkWebID-<version>.json

.EXAMPLE
    .\Get-DarkWebIDSpec.ps1 -ReferencePath .\doc.js -Verbose

    Saves a local copy of the spec & shows the progress

.EXAMPLE
    .\Get-DarkWebIDSpec.ps1 -WhatIf

    Shows what would be saved without writing any files

.INPUTS
    N/A

.OUTPUTS
    PSCustomObject

.LINK
    https://celerium.org

#>

<############################################################################################
                                        Code
############################################################################################>
#Requires -Version 5.1

#Region     [ Parameters ]

[CmdletBinding(DefaultParameterSetName = 'Online', SupportsShouldProcess = $true)]
    param (
        [Parameter(Mandatory = $false, ParameterSetName = 'Online')]
        [ValidateNotNullOrEmpty()]
        [string]$Uri = 'https://secure.darkwebid.com/sites/all/modules/custom/darkweb_ws/doc.js',

        [Parameter(Mandatory = $true, ParameterSetName = 'File')]
        [ValidateNotNullOrEmpty()]
        [string]$ReferencePath,

        [Parameter(Mandatory = $false)]
        [ValidateNotNullOrEmpty()]
        [string]$Product = 'DarkWebID',

        [Parameter(Mandatory = $false)]
        [ValidateNotNullOrEmpty()]
        [string]$OutputPath
    )

#EndRegion  [ Parameters ]

Write-Verbose ''
Write-Verbose "START - $(Get-Date -Format yyyy-MM-dd-HH:mm)"
Write-Verbose ''

$StartDate = Get-Date

#Region     [ Prerequisites ]

$RootPath = Split-Path -Path $PSScriptRoot -Parent
if (-not $OutputPath) { $OutputPath = Join-Path -Path $RootPath -ChildPath 'docs' }

# .NET uses the current directory of the process, so relative paths are resolved from the location of the session
$OutputPath = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($OutputPath)

. (Join-Path -Path $PSScriptRoot -ChildPath 'ConvertTo-DarkWebIDSpecJson.ps1')

$Utf8NoBom = [System.Text.UTF8Encoding]::new($false)

#EndRegion  [ Prerequisites ]

#Region     [ Download ]

Write-Verbose " - (1/3) - $(Get-Date -Format MM-dd-HH:mm) - Getting the spec"

if ($PSCmdlet.ParameterSetName -eq 'File') {

    if (-not (Test-Path -Path $ReferencePath -PathType Leaf)) { throw "The reference spec was not found at [ $ReferencePath ]" }

    $Source = $ReferencePath
    $Text   = [System.IO.File]::ReadAllText((Resolve-Path -LiteralPath $ReferencePath).ProviderPath, [System.Text.Encoding]::UTF8)

}
else {

    # The /api page is a viewer that needs a login, the spec that it shows is in the public doc.js file
    if ($Uri -match '^https?://secure\.darkwebid\.com/api/?(#.*)?$') {
        $Uri = 'https://secure.darkwebid.com/sites/all/modules/custom/darkweb_ws/doc.js'
    }

    $Source = $Uri

    # Windows PowerShell does not always negotiate TLS 1.2 by default
    if ($PSEdition -eq 'Desktop') {
        [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
    }

    # The progress bar makes downloads very slow on Windows PowerShell
    $ProgressPreference = 'SilentlyContinue'

    try { $Response = Invoke-WebRequest -Uri $Uri -Method GET -UseBasicParsing -ErrorAction Stop }
    catch { throw "Unable to download the spec from [ $Uri ] - $($_.Exception.Message)" }

    $Text = [System.Text.Encoding]::UTF8.GetString($Response.RawContentStream.ToArray())

}

#EndRegion  [ Download ]

#Region     [ Validate ]

Write-Verbose " - (2/3) - $(Get-Date -Format MM-dd-HH:mm) - Validating the spec"

$Json   = ConvertTo-DarkWebIDSpecJson -Text $Text -Source $Source
$Spec   = $Json | ConvertFrom-Json

if (-not $Spec.openapi -and -not $Spec.swagger) { throw "The file from [ $Source ] is not an OpenAPI spec, it does not have an openapi or swagger property" }
if (-not $Spec.paths -or @($Spec.paths.PSObject.Properties).Count -eq 0) { throw "The spec from [ $Source ] does not have any paths" }
if (-not $Spec.info.version) { throw "The spec from [ $Source ] does not have an info.version value" }

# Only characters that are safe in a file name on Windows, Linux, & macOS are kept
$Version    = ("$($Spec.info.version)").Trim() -replace '[^A-Za-z0-9._+-]', '_'
$FileName   = "$Product-$Version.json"
$FilePath   = Join-Path -Path $OutputPath -ChildPath $FileName
$Bytes      = $Utf8NoBom.GetBytes($Json)

#EndRegion  [ Validate ]

#Region     [ Save ]

Write-Verbose " - (3/3) - $(Get-Date -Format MM-dd-HH:mm) - Saving [ $FilePath ]"

$Status      = 'Created'
$ArchiveFile = $null

if (Test-Path -Path $FilePath -PathType Leaf) {

    $Existing = [System.IO.File]::ReadAllBytes($FilePath)

    $Sha        = [System.Security.Cryptography.SHA256]::Create()
    $SameFile   = [System.BitConverter]::ToString($Sha.ComputeHash($Existing)) -eq [System.BitConverter]::ToString($Sha.ComputeHash($Bytes))
    $Sha.Dispose()

    $Status = if ($SameFile) { 'Unchanged' } else { 'Replaced' }

}

if ($Status -eq 'Replaced') {

    # The previous file is kept so that nothing is lost
    $ArchiveFolder  = Join-Path -Path (Join-Path -Path (Join-Path -Path $RootPath -ChildPath 'build') -ChildPath 'Archive') -ChildPath (Get-Date -Format 'yyyyMMdd-HHmmss')
    $ArchiveFile    = Join-Path -Path $ArchiveFolder -ChildPath $FileName

    if ($PSCmdlet.ShouldProcess($FilePath, "Replace with the new spec (the existing file is copied to [ $ArchiveFile ])")) {
        New-Item -Path $ArchiveFolder -ItemType Directory -Force > $null
        Copy-Item -Path $FilePath -Destination $ArchiveFile -Force
        [System.IO.File]::WriteAllBytes($FilePath, $Bytes)
    }
    else { $ArchiveFile = $null }

}
elseif ($Status -eq 'Created') {

    if ($PSCmdlet.ShouldProcess($FilePath, 'Save the spec')) {
        if (-not (Test-Path -Path $OutputPath -PathType Container)) { New-Item -Path $OutputPath -ItemType Directory -Force > $null }
        [System.IO.File]::WriteAllBytes($FilePath, $Bytes)
    }

}

#EndRegion  [ Save ]

Write-Verbose ''
Write-Verbose "END - $(Get-Date -Format yyyy-MM-dd-HH:mm)"
Write-Verbose ''

$TimeToComplete = New-TimeSpan -Start $StartDate -End (Get-Date)
Write-Verbose 'Time to complete'
Write-Verbose ($TimeToComplete | Select-Object * -ExcludeProperty Ticks,Total*,Milli* | Out-String)

[PSCustomObject]@{
    Status      = $Status
    Path        = $FilePath
    Product     = $Product
    Version     = $Version
    Title       = "$($Spec.info.title)"
    Endpoints   = @($Spec.paths.PSObject.Properties).Count
    Source      = $Source
    ArchivePath = $ArchiveFile
}
