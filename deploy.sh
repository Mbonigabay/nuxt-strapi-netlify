#!/bin/bash

# Portfolio Deployment Script
# This script automates the static generation and git push flow.

MESSAGE=${1:-"Update content from local Strapi"}

echo "🚀 Starting deployment process..."

# 1. Generate static files
echo "📦 Generating static site..."
npm run generate

if [ $? -eq 0 ]; then
    echo "✅ Static site generated successfully."
    
    # 2. Add to git
    echo "git Adding changes..."
    git add .
    
    # 3. Commit
    echo "💾 Committing changes..."
    git commit -m "$MESSAGE"
    
    # 4. Push
    echo "⬆️ Pushing to GitHub..."
    git push origin main
    
    echo "🎉 Done! Netlify will now start the deployment."
else
    echo "❌ Static generation failed. Please check if Strapi is running locally."
    exit 1
fi
