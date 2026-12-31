function ConvertTo-DarkWebIDValue {
<#
    .SYNOPSIS
        Converts a name to the integer value that the Dark Web ID API uses

    .DESCRIPTION
        The ConvertTo-DarkWebIDValue cmdlet converts the name of an option, such as an industry or a
        user role, to the integer value that the Dark Web ID API expects

        This is an internal function that is used by the public functions, an unknown name throws an
        error that lists the valid names

    .PARAMETER Type
        Defines the type of value

        Allowed values:
        'Industry', 'EmployeeCount', 'NotificationPreference', 'DateFormat', 'UserRole', 'RecordStatus'

    .PARAMETER Name
        Defines the name to convert, the name is not case sensitive

    .EXAMPLE
        ConvertTo-DarkWebIDValue -Type Industry -Name 'Legal'

        Returns 9

    .EXAMPLE
        ConvertTo-DarkWebIDValue -Type RecordStatus -Name 'Resolved'

        Returns 2

    .NOTES
        N/A

    .LINK
        https://celerium.github.io/Celerium.DarkWebID/site/Internal/ConvertTo-DarkWebIDValue.html
#>

    [CmdletBinding()]
    [Alias('ConvertTo-DWIValue')]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateSet('Industry', 'EmployeeCount', 'NotificationPreference', 'DateFormat', 'UserRole', 'RecordStatus')]
        [string]$Type,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Name
    )

    begin {

        # The position of a name in its list is the value of the name
        $Values = @{
            Industry                = @(
                                        'Aerospace & Defense', 'Business & Professional Services', 'Construction & Engineering', 'Education & Research',
                                        'Energy & Transportation', 'Federal Government', 'Finance & Insurance', 'High-Tech & IT', 'Hospitality', 'Legal',
                                        'Manufacturing', 'Media & Entertainment', 'Medical & Healthcare', 'Non-Profit Organization', 'Pharmaceutical',
                                        'Retail & eCommerce', 'Service Provider', 'State/Local Government', 'Systems Integrator', 'Wireless Industry', 'Other'
                                    )
            EmployeeCount           = @('1-10', '11-50', '51-100', '101-250', '251+')
            NotificationPreference  = @('Never', 'Monthly', 'DailyAndMonthly')
            DateFormat              = @('M/D/Y', 'D-M-Y')
            UserRole                = @('Standard', 'Privileged')
            RecordStatus            = @('New', 'InProgress', 'Resolved', 'ThirdPartyTracking', 'SendingToPSA', 'SendingFailed')
        }

    }

    process {

        $Names = $Values[$Type]

        for ($Index = 0; $Index -lt $Names.Count; $Index++) {
            if ($Names[$Index] -eq $Name) { return $Index }
        }

        throw "The name [ $Name ] is not a valid [ $Type ], valid names are [ $($Names -join ', ') ]"

    }

    end {}

}
