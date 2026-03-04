param(
    [string]$Pattern = "*.mp4"
)

# Get all matching files in the current folder, sorted by name (or LastWriteTime if you prefer)
$Files = Get-ChildItem -Path . -Filter $Pattern | Sort-Object Name

if ($Files.Count -eq 0) {
    Write-Error "No files matching $Pattern found in the current folder."
    exit 1
}

# Use the first file for the date
$firstFile   = $Files[0].FullName

# Use the file's "Date modified" instead of creation date
$modifiedDate = (Get-Item $firstFile).LastWriteTime
$dateString   = $modifiedDate.ToString("dd-MM-yyyy")

$outputDir  = Split-Path -Parent $firstFile
$outputName = "$dateString.MP4"
$outputPath = Join-Path $outputDir $outputName

# Temp list file for ffmpeg
$tmpFile = [System.IO.Path]::GetTempFileName()

foreach ($f in $Files) {
    $full = $f.FullName
    $escaped = $full.Replace("'", "''")
    Add-Content -Path $tmpFile -Value "file '$escaped'" -Encoding ascii
}

& ffmpeg -f concat -safe 0 -i $tmpFile -c copy $outputPath

Remove-Item $tmpFile
