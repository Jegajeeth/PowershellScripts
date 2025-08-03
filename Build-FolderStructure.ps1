function Build-FolderStructure
{
    [cmdletBinding()]
    param(
        [parameter(mandatory = $true)]
        [string]
        $path,

        [Parameter(Mandatory = $true)]
        [int]
        $FileCount,

        [Parameter()]
        [boolean]
        $CreateFolderIfNotExisted
    )

    # $CurrentDir = Get-Location

    $item = Get-Item $path -ErrorAction SilentlyContinue
    if ($item) {
        if(-Not $item.PSIsContainer)
        {
            Write-Error "The provided path was a file. Folder is expected."
            break
        }
    }
    else {
        Write-Host "The path does not exist."
        if ($CreateFolderIfNotExisted) {

            Write-Host "Yet to create a folder at $path, Wish to continue!? (Y or N)"
            $Continue = Read-Host
            if ($Continue -eq "n" -OR $Continue -eq "N") {
                Write-Output "Stopping!"
                break
            }

            New-Item -Path $path -ItemType Directory
        }
        else {
            Write-Error "New folder can't be created! if want to create the folder if not existed, 
            please pass the value for the -CreateFolderIfNotExisted parameter."
            break
        }
    }
    # Set-Location($path | Split-Path) 
    # $ChangedDir = Get-Location
    # ($path | Split-Path)
    
    $WorkingDir = ($path | Split-Path -Resolve) + "\" + ($path | Split-Path -Leaf)
    
    

    Write-Host "Yet to create $FileCount files at the $WorkingDir, Wish to continue!? (Y or N)"
    $Continue = Read-Host
    if($Continue -eq "n" -OR $Continue -eq "N")
    {
        Write-Output "Stopping!"
        break
    }

    $existingFileCount = ( Get-ChildItem $WorkingDir | Measure-Object ).Count + 1

    for ($i = $existingFileCount; $i -lt ($FileCount + $existingFileCount); $i++) {

        $metaFolderDir = "$WorkingDir/$i"
        New-Item -Path $metaFolderDir -ItemType Directory

        $metaFileDir = "$metaFolderDir/Meta.Json"
        New-Item -Path $metaFileDir -ItemType File
    }

    Write-Output "The folders were created successfully at the $WorkingDir !"
}