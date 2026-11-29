param(
    [ValidateSet("vuln", "fixed")]
    [string]$Target = "fixed"
)

Set-Location (Join-Path $PSScriptRoot "..")
$env:TARGET = "http://bwapp-$Target"
New-Item -ItemType Directory -Force "tests/results" | Out-Null
$script = 'pytest -p no:cacheprovider -v -rA --junitxml=results/TARGET.xml 2>&1 | tee results/TARGET.log; exit ${PIPESTATUS[0]}'
docker compose --profile tests run --rm tests bash -c $script.Replace("TARGET", $Target)
exit $LASTEXITCODE
