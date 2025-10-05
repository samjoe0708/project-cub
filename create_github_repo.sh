#!/bin/bash
# Script to create a GitHub repository using GitHub API and push local code

REPO_NAME="cub.proj"
GITHUB_USER="samjoe0708"
GITHUB_TOKEN="YOUR_GITHUB_PERSONAL_ACCESS_TOKEN"

# Create repo using GitHub API
curl -H "Authorization: token $GITHUB_TOKEN" https://api.github.com/user/repos -d "{\"name\":\"$REPO_NAME\"}"

# Add remote and push code
git remote add origin https://github.com/$GITHUB_USER/$REPO_NAME.git
git push -u origin master
