param(
    [int]$Port = 8081
)

# marp-cli is installed next to this script, so run from here
Push-Location $PSScriptRoot
try {
    $env:PORT = $Port
    npx marp -s . --html --allow-local-files
} finally {
    Pop-Location
}
