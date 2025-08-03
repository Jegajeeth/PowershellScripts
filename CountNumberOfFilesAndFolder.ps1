function Measure-FilesAndFolders {
    [CmdletBinding()]
    param (
        # File path
        [Parameter(mandatory = $false)]
        [String]
        $Path = "C:\Users\$env:USERNAME\source\repos\PowerShell_Scripts",

        # File ending
        [Parameter(Mandatory = $false)]
        [String]
        $FileEnding = ".ps1"
    )

    begin {
        $FileCount = 0
        $DirectoryCount = 0
        $FileEndingCount = 0
        $i = 0
        $Events = Get-ChildItem -Path $Path -Recurse
    }

    process {
        foreach ($Item in Get-ChildItem -Path $Path -Recurse) {
            $i++
            if ($Item.mode.substring(0, 1) -eq "d") {
                $DirectoryCount++
            }
            if ($Item | Where-Object { $_ -match "$FileEnding+?" }) {
                $FileEndingCount++
            }
            else {
                $FileCount++
            }
            Write-Progress -Activity "Counting items..." -Status "Progress" -PercentComplete ($i / ($Events).Count * 100);
        }
        $TotalFileCount = $FileCount + $FileEndingCount
        Write-Host -ForegroundColor Cyan "`nMeasured files and folders in the path: $Path `n"
        Write-Host -ForegroundColor Green "Total directory count: $DirectoryCount"
        Write-Host -ForegroundColor Green "Total file count: $TotalFileCount"
        Write-Host -ForegroundColor Green "Total files ending with $($FileEnding): $FileEndingCount of $TotalFileCount files`n"
    }
}