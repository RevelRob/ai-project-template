#!/bin/bash

# --- Helper Functions ---
echo_green() {
    echo -e "\033[0;32m$1\033[0m"
}

echo_bold() {
    echo -e "\033[1m$1\033[0m"
}

# --- Introduction ---
echo_bold "Welcome to the Project Setup Script!"
echo "This script will initialize your new project with a standard template."
echo "It will ask for a few details, replace placeholders, and set up a clean environment."
echo

# --- Gather Project Details ---
read -p "Enter the name of your project (e.g., 'My Awesome App'): " PROJECT_NAME
read -p "Enter the author's name (e.g., 'Jane Doe'): " AUTHOR_NAME
read -p "Enter the author's GitHub username: " GITHUB_USERNAME

# Default to the current directory name if project name is empty
if [ -z "$PROJECT_NAME" ]; then
    PROJECT_NAME=$(basename "$PWD")
    echo "No project name entered. Using current directory name: $PROJECT_NAME"
fi

# --- File & Directory Operations ---
echo_bold "\nSetting up project structure..."

# Create a generic .gitignore file
echo "Creating a .gitignore file..."
cat > .gitignore << EOL
# General
.DS_Store
*.log
*.tmp
*~

# Environment
.env
.env.*
!.env.example

# Build output
build/
dist/
out/

# Dependencies
node_modules/
vendor/
EOL

# Create a LICENSE file (MIT)
echo "Creating a LICENSE file..."
cat > LICENSE << EOL
MIT License

Copyright (c) $(date +%Y) ${AUTHOR_NAME}

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
EOL

# --- Placeholder Replacement ---
echo_bold "\nReplacing placeholders in template files..."

# Array of files to process
files_to_process=(".github/"*.md ".github/"*.txt README.md)

# Use a temporary file for sed on macOS to avoid issues
for file in "${files_to_process[@]}"; do
    if [ -f "$file" ]; then
        echo "Updating $file..."
        sed -i.bak "s/\[PROJECT NAME\]/${PROJECT_NAME}/g" "$file"
        sed -i.bak "s/\[AUTHOR_NAME\]/${AUTHOR_NAME}/g" "$file"
        sed -i.bak "s/\[YOUR_USERNAME\]/${GITHUB_USERNAME}/g" "$file"
        rm "${file}.bak"
    fi
done

# --- Finalization ---
echo_bold "\nFinalizing setup..."

# Self-destruct the setup script
echo "Removing setup script..."
rm -- "$0"

echo_green "\n✅ Project setup complete!"
echo_bold "\nNext Steps:"
echo "1. Review the generated files (README.md, LICENSE, etc.) to ensure they are correct."
echo "2. Initialize a git repository: git init && git add . && git commit -m 'feat: initial project setup'"
echo "3. Create a new repository on GitHub."
echo "4. Link the local repository to the remote one and push your changes:"
echo "   git remote add origin https://github.com/${GITHUB_USERNAME}/${PROJECT_NAME}.git"
echo "   git branch -M main"
echo "   git push -u origin main"
echo