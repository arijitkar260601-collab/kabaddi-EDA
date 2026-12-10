#!/usr/bin/env bash
# Usage: ./push_to_github.sh <your-github-username>
set -e
USER_NAME="${1:?Usage: ./push_to_github.sh <github-username>}"
git init -b main
git add .
git commit -m "Kabaddi EDA with statistics"
if command -v gh >/dev/null; then
  gh repo create kabaddi-eda --public --source=. --push
else
  git remote add origin "https://github.com/$USER_NAME/kabaddi-eda.git"
  git push -u origin main   # create the empty repo 'kabaddi-eda' on github.com first
fi
echo "Repo: https://github.com/$USER_NAME/kabaddi-eda"
