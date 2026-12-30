#!/bin/sh
set -e
mkdir -p public
cp index.html public/index.html
curl -fsSL https://raw.githubusercontent.com/davidgabrielyt/THEO-JARVIS/main/atualizacoes/theo-1.8.apk.b64 | base64 -d > public/theo-1.8.apk
curl -fsSL https://raw.githubusercontent.com/davidgabrielyt/THEO-JARVIS/main/atualizacoes/theo-tv-1.0.2.apk.b64 | base64 -d > public/theo-tv-1.0.2.apk
curl -fsSL https://raw.githubusercontent.com/davidgabrielyt/THEO-JARVIS/main/atualizacoes/theo-2.0.apk.b64 | base64 -d > public/theo-2.0.apk
curl -fsSL https://raw.githubusercontent.com/davidgabrielyt/THEO-JARVIS/main/atualizacoes/theo-2.1.apk.b64 | base64 -d > public/theo-2.1.apk
curl -fsSL https://raw.githubusercontent.com/davidgabrielyt/THEO-JARVIS/main/atualizacoes/theo-2.2.apk.b64 | base64 -d > public/theo-2.2.apk
curl -fsSL https://raw.githubusercontent.com/davidgabrielyt/THEO-JARVIS/main/atualizacoes/theo-tv-1.0.3.apk.b64 | base64 -d > public/theo-tv-1.0.3.apk
curl -fsSL https://raw.githubusercontent.com/davidgabrielyt/THEO-JARVIS/main/atualizacoes/theo-2.3.apk.b64 | base64 -d > public/theo-2.3.apk
curl -fsSL https://raw.githubusercontent.com/davidgabrielyt/THEO-JARVIS/main/atualizacoes/theo-tv-1.0.4.apk.b64 | base64 -d > public/theo-tv-1.0.4.apk
curl -fsSL https://raw.githubusercontent.com/davidgabrielyt/THEO-JARVIS/main/atualizacoes/theo-2.4.apk.b64 | base64 -d > public/theo-2.4.apk
curl -fsSL https://raw.githubusercontent.com/davidgabrielyt/THEO-JARVIS/main/atualizacoes/theo-2.5.apk.b64 | base64 -d > public/theo-2.5.apk
curl -fsSL https://raw.githubusercontent.com/davidgabrielyt/THEO-JARVIS/main/atualizacoes/theo-2.6.apk.b64 | base64 -d > public/theo-2.6.apk
curl -fsSL https://raw.githubusercontent.com/davidgabrielyt/THEO-JARVIS/main/atualizacoes/theo-2.7.apk.b64 | base64 -d > public/theo-2.7.apk
curl -fsSL https://raw.githubusercontent.com/davidgabrielyt/THEO-JARVIS/main/atualizacoes/theo-2.8.apk.b64 | base64 -d > public/theo-2.8.apk
curl -fsSL https://raw.githubusercontent.com/davidgabrielyt/THEO-JARVIS/main/atualizacoes/theo-2.9.apk.b64 | base64 -d > public/theo-2.9.apk
curl -fsSL https://raw.githubusercontent.com/davidgabrielyt/THEO-JARVIS/main/atualizacoes/theo-3.0.apk.b64 | base64 -d > public/theo-3.0.apk
curl -fsSL https://raw.githubusercontent.com/davidgabrielyt/THEO-JARVIS/main/atualizacoes/theo-3.1.apk.b64 | base64 -d > public/theo-3.1.apk
ls -lh public
