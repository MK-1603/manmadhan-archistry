# Rebuild and verify the two distribution archives in each architect folder.
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem
$repoRoot = Split-Path $PSScriptRoot -Parent
$packages = @('Backend-engineer', 'Database-Architect', 'Frontend-Engineering', 'Idea-Validator', 'Security-Architect')

foreach ($package in $packages) {
    $packageRoot = Join-Path $repoRoot $package
    $skillFolders = @(Get-ChildItem -LiteralPath (Join-Path $packageRoot 'skill') -Directory)
    if ($skillFolders.Count -ne 1) { throw "Expected one skill folder in $package" }
    $architect = $skillFolders[0].Name

    foreach ($variant in @('Skill', 'Claude-Project')) {
        $source = if ($variant -eq 'Skill') { $skillFolders[0].FullName } else { Join-Path $packageRoot 'claude-project' }
        $archiveRoot = if ($variant -eq 'Skill') { $architect } else { "$architect-Claude-Project" }
        $zipPath = Join-Path $packageRoot "$architect-$variant.zip"
        $entries = @{}
        foreach ($file in Get-ChildItem -LiteralPath $source -File -Recurse) {
            $relative = $file.FullName.Substring($source.Length + 1).Replace('\', '/')
            $entries["$archiveRoot/$relative"] = $file.FullName
        }
        $entries["$archiveRoot/LICENSE"] = Join-Path $packageRoot 'LICENSE'

        # Fixed ordering and timestamps keep repeated builds stable.
        $stream = [IO.File]::Open($zipPath, [IO.FileMode]::Create)
        $archive = [IO.Compression.ZipArchive]::new($stream, [IO.Compression.ZipArchiveMode]::Create)
        try {
            foreach ($name in ($entries.Keys | Sort-Object)) {
                $entry = $archive.CreateEntry($name, [IO.Compression.CompressionLevel]::Optimal)
                $entry.LastWriteTime = [DateTimeOffset]::new(2026, 1, 1, 0, 0, 0, [TimeSpan]::Zero)
                $inputStream = [IO.File]::OpenRead($entries[$name])
                $outputStream = $entry.Open()
                try { $inputStream.CopyTo($outputStream) }
                finally { $inputStream.Dispose(); $outputStream.Dispose() }
            }
        }
        finally { $archive.Dispose(); $stream.Dispose() }

        # Verify every entry's path and contents against its source file.
        $archive = [IO.Compression.ZipFile]::OpenRead($zipPath)
        try {
            if ($archive.Entries.Count -ne $entries.Count) { throw "Entry count mismatch: $zipPath" }
            foreach ($entry in $archive.Entries) {
                if (-not $entries.ContainsKey($entry.FullName)) { throw "Unexpected entry: $($entry.FullName)" }
                $sha = [Security.Cryptography.SHA256]::Create()
                $entryStream = $entry.Open()
                try { $actual = [BitConverter]::ToString($sha.ComputeHash($entryStream)).Replace('-', '') }
                finally { $entryStream.Dispose(); $sha.Dispose() }
                $expected = (Get-FileHash -LiteralPath $entries[$entry.FullName] -Algorithm SHA256).Hash
                if ($actual -ne $expected) { throw "Content mismatch: $($entry.FullName)" }
            }
            Write-Output "$package/$architect-$variant.zip: verified $($entries.Count) files"
        }
        finally { $archive.Dispose() }
    }
}
