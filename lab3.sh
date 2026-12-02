
#!/bin/bash

echo "===== GIT LAB 3 AUTOMATION ====="

# Step 1: Git configuration
git config --global init.defaultBranch main

echo "===== GIT CONFIGURATION ====="
git config --list

# Step 2: Initialize repository if needed
git init

# Step 3: Create project files if missing
[ -f main.py ] || echo 'print("Hello, GitHub!")' > main.py
[ -f README.md ] || echo '# My First Repository' > README.md

# Step 4: Create .gitignore
printf '__pycache__/\n*.pyc\n.env\n' > .gitignore

echo "===== GITIGNORE ====="
cat .gitignore

# Step 5: Connect GitHub
if ! git remote get-url origin >/dev/null 2>&1; then
    git remote add origin https://github.com/Vivek-18-10/cse103-lab-LAB3.git
fi

echo "===== REMOTE ====="
git remote -v

# Step 6: Initial commit if needed
git add .
if ! git rev-parse HEAD >/dev/null 2>&1; then
    git commit -m "Initial commit"
fi


# Step 7: Push
git push -u origin main

# Step 8: Create changelog if missing
if [ ! -f CHANGELOG.md ]; then
    printf '# Changelog\n\n## v1.0 — Initial Release\n- Added main.py and README\n' > CHANGELOG.md
    git add CHANGELOG.md
    git commit -m "docs: add changelog file"
    git push
fi

# Step 9: Pull remote changes
echo "===== PULLING REMOTE CHANGES ====="
git pull

# Step 10: Final verification
echo "===== README ====="
echo "===== COMMIT HISTORY ====="
git log --oneline

echo "===== AUTOMATION COMPLETED ====="
cat README.md


