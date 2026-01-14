#!/bin/bash
# Quick deploy script voor oesterset.nl

echo "🚀 Deploying naar Vercel..."

# Check of vercel CLI geïnstalleerd is
if ! command -v vercel &> /dev/null; then
    echo "❌ Vercel CLI niet gevonden"
    echo "Installeer met: npm i -g vercel"
    exit 1
fi

# Deploy met production flag en cache clear
vercel --prod --force

echo "✅ Deployment compleet!"
echo "🌐 Check oesterset.nl - kan 30-60 sec duren voor cache ververst"
