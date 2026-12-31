function New-DarkWebIDUser {
<#
    .SYNOPSIS
        Creates a new user in an organization

    .DESCRIPTION
        The New-DarkWebIDUser cmdlet invokes the POST method of the /services/v2/user endpoint

        Provisions a new user in a direct child organization & returns the user

        Dark Web ID sends the user a welcome email with an activation link. The email address & the
        organization of a user can not be changed afterwards. Only organization users are supported

    .PARAMETER OrganizationId
        Defines the id of the organization of the user

    .PARAMETER FirstName
        Defines the first name of the user (Max: 191)

    .PARAMETER LastName
        Defines the last name of the user (Max: 191)

    .PARAMETER Email
        Defines the email address of the user, it must be unique (Max: 191)

    .PARAMETER Role
        Defines the role of the user

        Allowed values:
        'Standard', 'Privileged'

        Default value: Standard

    .EXAMPLE
        New-DarkWebIDUser -OrganizationId 123 -FirstName 'John' -LastName 'Doe' -Email 'user@example.com'

        Creates a standard user in the organization with the id 123, the user receives a welcome email

    .EXAMPLE
        New-DarkWebIDUser -OrganizationId 123 -FirstName 'John' -LastName 'Doe' -Email 'user@example.com' -Role Privileged -WhatIf

        Shows what would be created, nothing is sent to Dark Web ID

    .NOTES
        Endpoint : POST /services/v2/user

    .LINK
        https://celerium.github.io/Celerium.DarkWebID/site/Users/New-DarkWebIDUser.html
#>

    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    [Alias('New-DWIUser')]
    param (
        [Parameter(Mandatory = $true, ValueFromPipelineByPropertyName = $true)]
        [Alias('organization_id')]
        [ValidateRange(1, [int]::MaxValue)]
        [int]$OrganizationId,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [ValidateLength(1, 191)]
        [string]$FirstName,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [ValidateLength(1, 191)]
        [string]$LastName,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [ValidateLength(1, 191)]
        [string]$Email,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Standard', 'Privileged')]
        [string]$Role = 'Standard'
    )

    begin {

        $FunctionName = $MyInvocation.MyCommand.Name

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $Data = [ordered]@{
            organization_id = $OrganizationId
            first_name      = $FirstName
            last_name       = $LastName
            email           = $Email
            roles           = [int[]]@(ConvertTo-DarkWebIDValue -Type UserRole -Name $Role)
        }

        if ($PSCmdlet.ShouldProcess("Email [ $Email ] in OrganizationId [ $OrganizationId ]", 'New user')) {

            Invoke-DarkWebIDRequest -Method POST -ResourceURI '/services/v2/user' -Data $Data | ForEach-Object {
                if ($_.PSObject.Properties['data']) { $_.data } else { $_ }
            }

        }

    }

    end {}

}
