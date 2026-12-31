function Get-DarkWebIDReporting {
<#
    .SYNOPSIS
        Gets the automated report delivery configuration of an organization

    .DESCRIPTION
        The Get-DarkWebIDReporting cmdlet invokes the GET method of the
        /services/v2/reporting/{organization_id} endpoint

        Returns the recipients, subject, body, & schedule of the automated reports. The body is base64
        encoded by the API, the decoded text is added as BodyText (null when it can not be decoded)

    .PARAMETER OrganizationId
        Defines the id of the organization

    .PARAMETER Raw
        Returns the response of the API as is

    .EXAMPLE
        Get-DarkWebIDReporting -OrganizationId 123

        Returns the report delivery configuration of the organization with the id 123

    .EXAMPLE
        Get-DarkWebIDOrganization | Get-DarkWebIDReporting

        Returns the report delivery configuration of every organization of the first page

    .NOTES
        Endpoint : GET /services/v2/reporting/{organization_id}

    .LINK
        https://celerium.github.io/Celerium.DarkWebID/site/Reporting/Get-DarkWebIDReporting.html
#>

    [CmdletBinding()]
    [Alias('Get-DWIReporting')]
    param (
        [Parameter(Mandatory = $true, ValueFromPipeline = $true, ValueFromPipelineByPropertyName = $true)]
        [Alias('organization_id', 'id')]
        [ValidateRange(1, [int]::MaxValue)]
        [int]$OrganizationId,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName = $MyInvocation.MyCommand.Name

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        Invoke-DarkWebIDRequest -Method GET -ResourceURI "/services/v2/reporting/$OrganizationId" | ForEach-Object {

            if ($Raw) { $_ }
            else {

                $Report     = if ($_.PSObject.Properties['data']) { $_.data } else { $_ }
                $BodyText   = $null

                if ($Report.body) {
                    try {
                        # Throws for bytes that are not valid UTF-8 instead of replacing them
                        $BodyText = [System.Text.UTF8Encoding]::new($false, $true).GetString([System.Convert]::FromBase64String($Report.body))
                    }
                    catch { Write-Verbose "[ $FunctionName ] - The body of the organization [ $OrganizationId ] can not be decoded" }
                }

                $Report | Add-Member -NotePropertyName 'BodyText' -NotePropertyValue $BodyText -Force -PassThru

            }

        }

    }

    end {}

}
