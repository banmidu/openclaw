#!/usr/bin/env pwsh
$env:OPENCLAW_GATEWAY_TOKEN = "my-secret-token"
openclaw node run --host 127.0.0.1 --port 18789 --display-name "Windows Browser Node"
