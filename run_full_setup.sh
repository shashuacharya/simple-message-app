#!/bin/bash

echo "🔥 Starting Full Setup for Simple Full-Stack Project..."

############################################
#   GIT SETUP
############################################
echo "🔧 Setting up Git..."

# Initialize repo if not already initialized
if [ ! -d ".git" ]; then
    git init
    echo "✔ Git initialized"
else
    echo "✔ Git already initialized"
fi

# Add all files
git add .

# Create first commit
git commit -m "Initial full-stack project setup" 2>/dev/null || echo "✔ Commit already exists"

# Rename branch to main
git branch -M main

# Ask user for GitHub URL
echo "📌 Enter your GitHub repo URL (example: https://github.com/yourname/simple-message-app.git):"
read GITURL

if [ -n "$GITURL" ]; then
    git remote remove origin 2>/dev/null
    git remote add origin $GITURL
    echo "✔ Remote origin added"
    
    echo "⬆ Pushing to GitHub..."
    git push -u origin main
else
    echo "⚠ No GitHub URL entered. Skipping push."
fi


############################################
#   BACKEND SETUP
############################################
echo "📦 Installing backend dependencies..."
cd backend
npm install

echo "🚀 Starting backend server..."
node server.js &
BACKEND_PID=$!

sleep 2


############################################
#   FRONTEND OPEN
############################################
echo "🌐 Opening frontend..."
cd ../frontend

# Attempt to auto-open in browser
if command -v xdg-open > /dev/null; then
    xdg-open index.html
elif command -v open > /dev/null; then
    open index.html
else
    echo "❗ Could not auto-open browser. Open frontend/index.html manually."
fi

# Keep backend alive
wait $BACKEND_PID
