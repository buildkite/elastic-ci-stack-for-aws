# Run on a stack instance: powershell -NoProfile -File tests/windows/test-schannel-pq.ps1
# Checks that Schannel offers hybrid post-quantum TLS key exchange without
# depending on an external endpoint. A local TLS 1.3 server accepts only
# X25519MLKEM768, so the handshake succeeds only when Schannel offers it.
# OpenSSL comes from Git for Windows, and curl.exe in System32 uses Schannel.
# Windows PowerShell 5.1 turns native stderr into errors under 'Stop', so this
# script checks exit codes instead.
$ErrorActionPreference = 'Continue'
$openssl = (Get-Command openssl.exe).Source
$dir = New-Item -ItemType Directory -Path (Join-Path $env:TEMP "schannel-pq-$([guid]::NewGuid())")
$server = $null
try {
    & $openssl req -x509 -newkey ec -pkeyopt ec_paramgen_curve:P-256 -nodes -days 1 `
        -subj /CN=localhost -keyout "$dir\key.pem" -out "$dir\cert.pem" 2>&1 | Out-Null
    if ($LASTEXITCODE -ne 0) { throw "openssl req failed" }
    $server = Start-Process -FilePath $openssl -PassThru -WindowStyle Hidden `
        -RedirectStandardOutput "$dir\server.log" -RedirectStandardError "$dir\server.err" `
        -ArgumentList 's_server', '-accept', '127.0.0.1:4433', '-tls1_3', '-groups', 'X25519MLKEM768',
        '-cert', "$dir\cert.pem", '-key', "$dir\key.pem", '-www'
    Start-Sleep -Seconds 2
    & "$env:SystemRoot\System32\curl.exe" --silent --show-error --insecure --ssl-no-revoke `
        --output NUL https://127.0.0.1:4433/ 2>&1 | Out-Null
    if ($LASTEXITCODE -ne 0) { throw "Schannel did not negotiate X25519MLKEM768 (curl exit $LASTEXITCODE)" }
    Write-Output "Schannel negotiated X25519MLKEM768"
} finally {
    if ($server) { Stop-Process -Id $server.Id -Force -ErrorAction SilentlyContinue }
    Remove-Item -Recurse -Force $dir -ErrorAction SilentlyContinue
}
