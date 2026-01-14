#!/bin/bash
set -e

echo "🚀 Deploying oesterset.nl met €80 prijs..."

# Check Vercel CLI
if ! command -v vercel &> /dev/null; then
    echo ""
    echo "❌ Vercel CLI niet geïnstalleerd"
    echo ""
    echo "Installeer met:"
    echo "  npm install -g vercel"
    echo ""
    echo "OF gebruik Optie 1 via dashboard (zie README)"
    exit 1
fi

# Deploy naar production met force (cache bypass)
echo "📦 Deploying naar productie..."
vercel --prod --yes --force

echo ""
echo "✅ Deployment compleet!"
echo "🌐 Check oesterset.nl over 30-60 seconden"
echo "💶 Prijs zou nu €80 moeten zijn"
echo ""
