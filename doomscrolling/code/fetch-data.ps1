# Run from any directory in PowerShell. The validated sources are saved under data/raw.
$ErrorActionPreference = 'Stop'
$rawDirectory = Join-Path (Split-Path -Parent $PSScriptRoot) 'data/raw'
New-Item -ItemType Directory -Path $rawDirectory -Force | Out-Null

$sources = @(
    @{
        Name = 'twitter.sav'
        Url = 'https://osf.io/download/2vs6y/'
        SHA256 = '639b18c96558332996f75d3dd162c45257b7ba0ee6779c6c6e92284885d3b344'
    },
    @{
        Name = 'youtube.sav'
        Url = 'https://osf.io/download/wn3g7/'
        SHA256 = '900e51c844f1456d815b7bb973b225321eef4cbd4f97924ce3383258f915745a'
    },
    @{
        Name = 'upworthy.csv'
        Url = 'https://osf.io/download/fyuqb/'
        SHA256 = 'cd614a31bba6da999d3767d93f2bc96c7f6abecbe4f36f98e22dc5cd4349933b'
    }
)

foreach ($source in $sources) {
    $file = Join-Path $rawDirectory $source.Name
    if ((Test-Path -LiteralPath $file) -and (Get-FileHash -LiteralPath $file -Algorithm SHA256).Hash -eq $source.SHA256) {
        Write-Output "Verified $($source.Name)"
        continue
    }
    $partialFile = "$file.partial"
    Invoke-WebRequest -Uri $source.Url -OutFile $partialFile
    if ((Get-FileHash -LiteralPath $partialFile -Algorithm SHA256).Hash -ne $source.SHA256) {
        throw "Checksum mismatch for $($source.Name) at $partialFile"
    }
    Move-Item -LiteralPath $partialFile -Destination $file -Force
    Write-Output "Downloaded and verified $($source.Name)"
}
