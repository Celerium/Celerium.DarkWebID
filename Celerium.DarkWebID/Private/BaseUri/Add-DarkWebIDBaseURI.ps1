function Add-DarkWebIDBaseURI {
<#
    .SYNOPSIS
        Sets the base URI for the Dark Web ID API connection

    .DESCRIPTION
        The Add-DarkWebIDBaseURI cmdlet sets the base URI which is used
        to construct the full URI for all API calls

        The endpoint paths such as /services/v2/organization are added by each function

        By default the Dark Web ID server is used:
            https://secure.darkwebid.com

    .PARAMETER BaseURI
        Sets the base URI for the Dark Web ID API connection

        The base URI must be an absolute https url, a trailing slash is removed

        Default value: https://secure.darkwebid.com

    .EXAMPLE
        Add-DarkWebIDBaseURI

        The base URI will use https://secure.darkwebid.com

    .EXAMPLE
        Add-DarkWebIDBaseURI -BaseURI 'https://secure.darkwebid.com/'

        The base URI will use https://secure.darkwebid.com

    .EXAMPLE
        'https://secure.darkwebid.com' | Add-DarkWebIDBaseURI

        The base URI is passed in from the pipeline

    .NOTES
        N/A

    .LINK
        https://celerium.github.io/Celerium.DarkWebID/site/Internal/Add-DarkWebIDBaseURI.html
#>

    [CmdletBinding(DefaultParameterSetName = 'CustomUri')]
    [Alias('Set-DarkWebIDBaseURI', 'Add-DWIBaseURI', 'Set-DWIBaseURI')]
    Param (
        [Parameter(Mandatory = $false, ValueFromPipeline = $true, Position = 0)]
        [ValidateNotNullOrEmpty()]
        [string]$BaseURI = 'https://secure.darkwebid.com'
    )

    begin {}

    process {

        $ParsedUri = $null
        if (-not [System.Uri]::TryCreate($BaseURI.Trim(), [System.UriKind]::Absolute, [ref]$ParsedUri) -or $ParsedUri.Scheme -ne 'https') {
            throw "The base URI [ $BaseURI ] is not valid, it must be an absolute https url such as https://secure.darkwebid.com"
        }

        $NormalizedUri = $ParsedUri.GetLeftPart([System.UriPartial]::Path).TrimEnd('/')

        Write-Verbose "Using URI: [ $NormalizedUri ]"
        Set-Variable -Name 'DarkWebIDModuleBaseUri' -Value $NormalizedUri -Option ReadOnly -Scope Global -Force

    }

    end {}

}
