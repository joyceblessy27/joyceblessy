#!/bin/bash
# Quick Setup Script for AccessiScan

echo "🚀 AccessiScan Setup"
echo "===================="

# Check if Node.js is installed
if ! command -v node &> /dev/null
then
    echo "❌ Node.js is not installed. Please install it first."
    exit 1
fi

echo "✅ Node.js found: $(node --version)"

# Install dependencies
echo ""
echo "📦 Installing dependencies..."
npm install

# Create .env file
if [ ! -f .env ]; then
    echo ""
    echo "📝 Creating .env file..."
    cp .env.example .env
    echo "✅ .env created. You can add Claude API key later if needed."
fi

echo ""
echo "🎉 Setup complete!"
echo ""
echo "To start the scanner, run:"
echo "  npm start"
echo ""
echo "Then open: http://localhost:3000"
echo ""
