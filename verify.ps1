$ErrorActionPreference = "Stop"
$manifest = @{}
Get-Content "$PSScriptRoot\SHA256SUMS.txt" | ForEach-Object {
    if ($_ -match '^([0-9a-f]{64})\s+(.+)$') { $manifest[$matches[2]] = $matches[1] }
}
if ($manifest.Count -lt 13) { Write-Error "TAMPER DETECTED: Manifest truncated!"; exit 1 }
$diskFiles = Get-ChildItem "$PSScriptRoot" -Recurse -File | Where-Object { $_.Name -ne "SHA256SUMS.txt" }
if ($diskFiles.Count -ne $manifest.Count) { Write-Error "TAMPER DETECTED: File count mismatch! Disk=$($diskFiles.Count) Manifest=$($manifest.Count)"; exit 1 }
foreach ($f in $diskFiles) {
    if ($f.Attributes -band [IO.FileAttributes]::ReparsePoint) { Write-Error "TAMPER DETECTED: Symlink/ReparsePoint blocked ($($f.Name))"; exit 1 }
    $rel = $f.FullName.Substring($PSScriptRoot.Length + 1).Replace('\', '/')
    if (-not $manifest.ContainsKey($rel)) { Write-Error "TAMPER DETECTED: Unlisted file $rel"; exit 1 }
    $actual = (Get-FileHash $f.FullName -Algorithm SHA256).Hash.ToLower()
    if ($actual -ne $manifest[$rel]) { Write-Error "TAMPER DETECTED in $rel"; exit 1 }
}
if (Test-Path "$PSScriptRoot\HESTIA_Millennium.exe") {
    $sig = Get-AuthenticodeSignature "$PSScriptRoot\HESTIA_Millennium.exe"
    if ($sig.Status -eq "HashMismatch" -or $sig.SignerCertificate.Thumbprint -ne "7B677BD04A1D9AC21C52F830BDDFAF0D5BBA3BDF") {
        Write-Error "TAMPER DETECTED: Authenticode signature invalid or wrong publisher!"; exit 1
    }
}
$cert = New-Object System.Security.Cryptography.X509Certificates.X509Certificate2("$PSScriptRoot\HestiaProofs_Publisher.cer")
if ($cert.Thumbprint -ne "7B677BD04A1D9AC21C52F830BDDFAF0D5BBA3BDF") {
    Write-Error "TAMPER DETECTED: Publisher certificate thumbprint mismatch!"; exit 1
}
Write-Host "All $($diskFiles.Count) files + Publisher Certificate (7B677BD0...) verified!" -ForegroundColor Green
lean "$PSScriptRoot\Millennium7.lean"
lean "$PSScriptRoot\MaurelleUnifiedKernel.lean"
