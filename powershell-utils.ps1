function killport($port) {
    $pids = netstat -ano | findstr ":$port" |
        ForEach-Object { ($_ -split "\s+")[-1] } |
        Where-Object { $_ -match '^\d+$' -and $_ -ne "0" } |
        Sort-Object -Unique

    if ($pids) {
        $pids | ForEach-Object {
            try { Stop-Process -Id $_ -Force -ErrorAction Stop }
            catch { Write-Warning "Could not stop PID $_" }
        }
        "Killed PIDs: $($pids -join ', ')"
    } else {
        "No process found on port $port"
    }
}

Set-Alias kp killport