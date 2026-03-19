#!/bin/bash

# Quick deploy script for Firebase Hosting

echo "🚀 Deploying to Firebase Hosting..."
echo ""

# Check if firebase is installed
if ! command -v firebase &> /dev/null; then
    echo "❌ Firebase CLI not found. Installing..."
    npm install -g firebase-tools
fi

# Check if user is logged in
if ! firebase projects:list &> /dev/null; then
    echo "🔐 Please login to Firebase..."
    firebase login
fi

# Deploy
echo "📦 Deploying your apps..."
firebase deploy

echo ""
echo "✅ Deployment complete!"
echo "🌐 Your apps are now live!"
echo ""
echo "Run 'firebase hosting:channel:list' to see your URL"
