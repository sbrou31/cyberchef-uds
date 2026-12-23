#!/usr/bin/env bash
set -euo pipefail

VERSION="v11.7.0"
URL=$(curl -s "https://api.github.com/repos/gchq/CyberChef/releases/tags/${VERSION}" | grep -o 'https://[^"]*\.zip' | head -n 1)

curl -L -o cyberchef.zip "$URL"
rm -rf site
unzip -q cyberchef.zip -d site
mv site/CyberChef_*.html site/index.html
echo "CyberChef ${VERSION} ready in ./site"
