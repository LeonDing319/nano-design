# Install Nano Design on Windows, then start it.
# Run it again later to update and start.

$dir = Join-Path $HOME "nano-design"
$port = if ($env:PORT) { $env:PORT } else { "3000" }

# 1. Check the tools it needs.
foreach ($tool in "git", "node", "npm") {
  if (-not (Get-Command $tool -ErrorAction SilentlyContinue)) {
    Write-Host "Nano Design needs $tool. Install Git and Node.js (https://nodejs.org), then run this again."
    return
  }
}
node -e "const [a, b] = process.versions.node.split('.').map(Number); process.exit(a > 20 || (a === 20 && b >= 9) ? 0 : 1)"
if ($LASTEXITCODE -ne 0) {
  Write-Host "Nano Design needs Node.js 20.9 or newer. You have $(node -v). Update it at https://nodejs.org, then run this again."
  return
}

# 2. Download it, or update the copy that is already there.
if (Test-Path (Join-Path $dir ".git")) {
  Write-Host "Updating Nano Design in $dir"
  git -C $dir pull --ff-only
} else {
  Write-Host "Downloading Nano Design to $dir"
  git clone --depth 1 https://github.com/LeonDing319/nano-design.git $dir
}
if ($LASTEXITCODE -ne 0) { return }

# 3. Build it.
Set-Location (Join-Path $dir "nano-design")
npm install
if ($LASTEXITCODE -ne 0) { return }
npm run build
if ($LASTEXITCODE -ne 0) { return }

# 4. Open the browser once the app is up, and start the app.
$url = "http://localhost:$port"
Start-Process powershell -WindowStyle Hidden -ArgumentList "-Command", "Start-Sleep 3; Start-Process $url"

Write-Host "Nano Design is running at $url. Press Ctrl+C to stop it."
$env:PORT = $port
npm start
