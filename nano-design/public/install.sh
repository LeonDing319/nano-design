#!/bin/sh
# Install Nano Design on macOS or Linux, then start it.
# Run it again later to update and start.
set -e

DIR="$HOME/nano-design"
PORT="${PORT:-3000}"

# 1. Check the tools it needs.
for tool in git node npm; do
  if ! command -v "$tool" >/dev/null 2>&1; then
    echo "Nano Design needs $tool. Install Git and Node.js (https://nodejs.org), then run this again."
    exit 1
  fi
done
if ! node -e 'const [a, b] = process.versions.node.split(".").map(Number); process.exit(a > 20 || (a === 20 && b >= 9) ? 0 : 1)'; then
  echo "Nano Design needs Node.js 20.9 or newer. You have $(node -v). Update it at https://nodejs.org, then run this again."
  exit 1
fi

# 2. Download it, or update the copy that is already there.
if [ -d "$DIR/.git" ]; then
  echo "Updating Nano Design in $DIR"
  git -C "$DIR" pull --ff-only
else
  echo "Downloading Nano Design to $DIR"
  git clone --depth 1 https://github.com/LeonDing319/nano-design.git "$DIR"
fi

# 3. Build it.
cd "$DIR/nano-design"
npm install
npm run build

# 4. Open the browser once the app is up, and start the app.
URL="http://localhost:$PORT"
if command -v open >/dev/null 2>&1; then OPEN=open; else OPEN=xdg-open; fi
(sleep 3; "$OPEN" "$URL" >/dev/null 2>&1 || true) &

echo "Nano Design is running at $URL. Press Ctrl+C to stop it."
PORT="$PORT" npm start
