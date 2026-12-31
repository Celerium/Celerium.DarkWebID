function Get-DarkWebIDUserPreference {
<#
    .SYNOPSIS
        Gets the notification preference & date format of a user

    .DESCRIPTION
        The Get-DarkWebIDUserPreference cmdlet invokes the GET method of the
        /services/v2/user/{user_id}/preferences endpoint

    .PARAMETER UserId
        Defines the id of the user

    .PARAMETER Raw
        Returns the response of the API as is

    .EXAMPLE
        Get-DarkWebIDUserPreference -UserId 123

        Returns the preferences of the user with the id 123

    .EXAMPLE
        Get-DarkWebIDOrganizationUser -OrganizationId 123 | Get-DarkWebIDUserPreference

        Returns the preferences of the users of an organization

    .NOTES
        Endpoint : GET /services/v2/user/{user_id}/preferences

    .LINK
        https://celerium.github.io/Celerium.DarkWebID/site/Users/Get-DarkWebIDUserPreference.html
#>

    [CmdletBinding()]
    [Alias('Get-DWIUserPreference')]
    param (
        [Parameter(Mandatory = $true, ValueFromPipeline = $true, ValueFromPipelineByPropertyName = $true)]
        [Alias('user_id', 'id')]
        [ValidateRange(1, [int]::MaxValue)]
        [int]$UserId,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName = $MyInvocation.MyCommand.Name

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        Invoke-DarkWebIDRequest -Method GET -ResourceURI "/services/v2/user/$UserId/preferences" | ForEach-Object {
            if ($Raw -or -not $_.PSObject.Properties['data']) { $_ } else { $_.data }
        }

    }

    end {}

}
