#!/bin/bash

# Mercurial Offline Multi-User Demo Script
# Author: Teerth Kulkarni
# This script automates the demonstration of Mercurial version control

set -e  # Exit on error

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}Mercurial Multi-User Demo${NC}"
echo -e "${BLUE}========================================${NC}\n"

# Clean up any existing demo
if [ -d ~/Desktop/oss/2/hg_demo ]; then
    echo -e "${YELLOW}Cleaning up existing demo...${NC}"
    rm -rf ~/Desktop/oss/2/hg_demo
fi

# Create working directory
echo -e "${GREEN}Step 0: Creating workspace...${NC}"
mkdir -p ~/Desktop/oss/2/hg_demo
cd ~/Desktop/oss/2/hg_demo

# Step 1: Team Leader creates central repo
echo -e "\n${GREEN}Step 1: Team Leader creates central repository${NC}"
mkdir hub
cd hub
hg init project-repo
echo "Central repository created!"
cd ..

# Step 2: Coder1 initial commit
echo -e "\n${GREEN}Step 2: Coder1 - Initial commit${NC}"
hg clone hub/project-repo coder1
cd coder1
echo "print('Hi, I am Teerth')" > app.py
hg add app.py
hg commit -m "Coder1: Initial commit with app.py"
hg push
echo "Coder1 pushed initial code!"
cd ..

# Step 3: Coder2 adds feature
echo -e "\n${GREEN}Step 3: Coder2 - Adding login feature${NC}"
hg clone hub/project-repo coder2
cd coder2
hg pull
hg update
echo "def login(): pass" >> app.py
hg commit -m "Coder2: Added login function"
hg push
echo "Coder2 pushed login feature!"
cd ..

# Step 4: Team Leader reviews
echo -e "\n${GREEN}Step 4: Team Leader reviews changes${NC}"
cd hub/project-repo
hg pull
hg update
echo -e "${YELLOW}Current code in central repo:${NC}"
cat app.py
cd ../..

# Step 5: Coder1 creates branch
echo -e "\n${GREEN}Step 5: Coder1 creates feature-logout branch${NC}"
cd coder1
hg pull
hg update
hg branch feature-logout
echo "def logout(): pass" >> app.py
hg commit -m "Coder1: Added logout function in feature-logout branch"
hg push --new-branch
echo "Coder1 pushed logout branch!"
cd ..

# Step 6: Coder2 creates another branch
echo -e "\n${GREEN}Step 6: Coder2 creates feature-login-enhanced branch${NC}"
cd coder2
hg pull
hg update
hg branch feature-login-enhanced
echo "def validate_user(): pass" >> app.py
hg commit -m "Coder2: Enhanced login with validation in feature-login-enhanced branch"
hg push --new-branch
echo "Coder2 pushed enhanced login branch!"
cd ..

# Step 7: Team Leader merges
echo -e "\n${GREEN}Step 7: Team Leader merges branches${NC}"
hg clone hub/project-repo admin
cd admin
hg pull

echo -e "${YELLOW}Available branches:${NC}"
hg branches

hg update feature-logout
hg merge feature-login-enhanced

# Check if there's a conflict
if [ $? -eq 0 ]; then
    hg commit -m "Team Leader: Merged feature-logout and feature-login-enhanced"
else
    echo -e "${YELLOW}Merge conflict detected! Resolving...${NC}"
    # Manually create the resolved version
    cat > app.py << 'EOF'
print('Hi, I am Teerth')
def login(): pass
def logout(): pass
def validate_user(): pass
EOF
    hg resolve --mark app.py
    hg commit -m "Team Leader: Merged feature-logout and feature-login-enhanced (resolved conflicts)"
fi

hg push
echo "Team Leader merged all branches!"
cd ..

# Step 8: Show differences and history
echo -e "\n${GREEN}Step 8: Demonstrating code differences and history${NC}"
cd admin

echo -e "\n${YELLOW}=== Commit History Graph ===${NC}"
hg log --graph --template "{node|short} - {branch} - {desc|firstline}\n"

echo -e "\n${YELLOW}=== Final Merged Code ===${NC}"
cat app.py

cd ..

# Final summary
echo -e "\n${BLUE}========================================${NC}"
echo -e "${BLUE}Demo Complete!${NC}"
echo -e "${BLUE}========================================${NC}"
echo -e "\n${GREEN}Summary:${NC}"
echo "- Central repo: ~/Desktop/oss/2/hg_demo/hub/project-repo"
echo "- Coder1 workspace: ~/Desktop/oss/2/hg_demo/coder1"
echo "- Coder2 workspace: ~/Desktop/oss/2/hg_demo/coder2"
echo "- Admin workspace: ~/Desktop/oss/2/hg_demo/admin"
echo ""
echo -e "${YELLOW}To explore further:${NC}"
echo "  cd ~/Desktop/oss/2/hg_demo/admin"
echo "  hg log --graph"
echo "  cat app.py"
echo ""
