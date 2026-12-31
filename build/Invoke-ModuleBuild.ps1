<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: Invoke-ModuleBuild.ps1
    Type: PowerShell

        AUTHOR:  David Schulte
        DATE:    2023-04-1
        EMAIL:   celerium@Celerium.org
        Updated: 2026-11-21

    TODO:

.SYNOPSIS
    Builds & prepares a PowerShell module for deployment

.DESCRIPTION
    The Invoke-ModuleBuild.ps1 script builds & prepares a PowerShell
    module for deployment

    The built module (build\<ModuleName>\<Version>) contains the module manifest & a single
    .psm1 file with every private & public function

    The NestedModules, FunctionsToExport, & AliasesToExport of the source manifest are refreshed
    with Update-ModuleManifestExports.ps1 before the module is built

    The API spec is not part of the built module, the module does not read it at runtime

.PARAMETER ModuleName
    The name of the module to build

    Example: Celerium.DarkWebID

.PARAMETER Version
    The module version (must be a valid System.Version such as PowerShell supports for modules)

.PARAMETER UnversionedOutputDirectory
    Overrides the VersionedOutputDirectory, producing an OutputDirectory without a version number as the last folder

.EXAMPLE
    .\Invoke-ModuleBuild.ps1 -Version 1.2.3

    Compiles the module files located in ..\moduleName and builds
    a combined module in ...\build\moduleName\1.2.3

.INPUTS
    N/A

.OUTPUTS
    N/A

.LINK
    https://celerium.org

#>

<############################################################################################
                                        Code
############################################################################################>
#Requires -Version 5.1

#Region  [ Parameters ]

[CmdletBinding(SupportsShouldProcess = $true)]
    param (
        [Parameter(Mandatory = $false)]
        [ValidateNotNullOrEmpty()]
        [string]$ModuleName = 'Celerium.DarkWebID',

        [Parameter(Mandatory=$true)]
        [ValidateNotNullOrEmpty()]
        [string]$Version,

        [Parameter(Mandatory=$false)]
        [switch]$UnversionedOutputDirectory
    )

#EndRegion  [ Parameters ]

Write-Verbose ''
Write-Verbose "START - $(Get-Date -Format yyyy-MM-dd-HH:mm) - [ $($PSCmdlet.ParameterSetName) ]"
Write-Verbose ''

#Region     [ Prerequisites ]

$StartDate = Get-Date

#EndRegion  [ Prerequisites ]

#Region     [ Build Module ]

try {

    # Not a #Requires statement because that prevents the exit code from reaching the caller when run with -File
    Import-Module -Name ModuleBuilder -MinimumVersion 3.2.18 -ErrorAction Stop -Verbose:$false

    $RootPath = Split-Path -Path $PSScriptRoot -Parent

    $ModulePath         = Join-Path -Path $RootPath -ChildPath $ModuleName
    $SourcePath         = Join-Path -Path $ModulePath -ChildPath "$ModuleName.psd1"
    $OutputDirectory    = Join-Path -Path $RootPath -ChildPath "build"

    # The source manifest must list every file, function, & alias before it is built
    $global:LASTEXITCODE = 0
    & (Join-Path -Path $PSScriptRoot -ChildPath 'Update-ModuleManifestExports.ps1') -ModuleName $ModuleName
    if ($LASTEXITCODE -ne 0) { throw "Update-ModuleManifestExports.ps1 failed, the module was not built" }

    $Params = @{
        SourcePath      = $SourcePath
        OutputDirectory = $OutputDirectory
        Version         = $Version
        PublicFilter    = Join-Path -Path 'Private','Public' -ChildPath "*.ps1"
        UnversionedOutputDirectory = $UnversionedOutputDirectory
    }

    # Other programs (such as antivirus software) can lock the new files for a moment, the build is then run again
    $Attempt = 0
    do {

        $Attempt++
        $IsBuilt = $false

        try {
            Build-Module @Params -Verbose -ErrorAction Stop
            $IsBuilt = $true
        }
        catch [System.IO.IOException] {
            if ($Attempt -ge 5) { throw }
            Write-Warning "The build attempt [ $Attempt ] failed, trying again - $($_.Exception.Message)"
            Start-Sleep -Seconds 1
        }

    } until ($IsBuilt)

    #Replace & comment out NestedModules from nonBuilt module
    $ModulePathBuilt = if ($UnversionedOutputDirectory) { Join-Path -Path (Join-Path -Path $OutputDirectory -ChildPath $ModuleName) -ChildPath "$ModuleName.psd1" }
                        else { Join-Path -Path (Join-Path -Path (Join-Path -Path $OutputDirectory -ChildPath $ModuleName) -ChildPath $Version) -ChildPath "$ModuleName.psd1" }
    Update-Metadata -Path $ModulePathBuilt -PropertyName NestedModules -Value  @()

    # ModuleBuilder exports a name for every file, the Initialize file does not define a function
    $SourceManifest = Import-PowerShellDataFile -Path $SourcePath
    Update-Metadata -Path $ModulePathBuilt -PropertyName FunctionsToExport -Value @($SourceManifest.FunctionsToExport)
    (Get-Content -Path $ModulePathBuilt -Raw) -replace 'NestedModules = @\(\)', '# NestedModules = @()' | Set-Content -Path $ModulePathBuilt

    # The API spec is not copied into the built module, the module does not read it at runtime
    # The spec stays in the repository (docs folder) where the build & spec scripts use it

}
catch {
    Write-Error $_
    exit 1
}

#EndRegion  [ Build Module ]

Write-Verbose ''
Write-Verbose "END - $(Get-Date -Format yyyy-MM-dd-HH:mm)"
Write-Verbose ''

$TimeToComplete = New-TimeSpan -Start $StartDate -End (Get-Date)
Write-Verbose 'Time to complete'
Write-Verbose ($TimeToComplete | Select-Object * -ExcludeProperty Ticks,Total*,Milli* | Out-String)