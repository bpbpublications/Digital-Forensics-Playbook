# Security-EventLogs.ps1

function Get-SecurityEventLogs {
    <#
        .DESCRIPTION
        Get a list of security logs from Windows event logs.

        .PARAMETER NumberOfLogs
        Number of logs.
    #>
    [CmdletBinding()]
    Param
    (
        [Parameter(mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [uint16] 
        $NumberOfLogs
    )

    $EventLogs = Get-EventLog -LogName Security -Newest $NumberOfLogs

    return $EventLogs
}

# Call the function for getting a list of security event logs
Get-SecurityEventLogs -NumberOfLogs 5