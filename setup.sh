#!/bin/bash

# Semantic Release Setup Script
# This script helps you set up Semantic Release for your project

set -e

echo "🚀 Setting up Semantic Release..."
echo ""

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Step 1: Install dependencies
echo -e "${BLUE}📦 Step 1: Installing dependencies...${NC}"
npm install
echo -e "${GREEN}✓ Dependencies installed${NC}"
echo ""

# Step 2: Initialize Husky
echo -e "${BLUE}🐕 Step 2: Setting up Husky for commit linting...${NC}"
npx husky init
echo 'npx --no -- commitlint --edit $1' > .husky/commit-msg
chmod +x .husky/commit-msg
echo -e "${GREEN}✓ Husky configured${NC}"
echo ""

# Step 3: Create docs directory if it doesn't exist
echo -e "${BLUE}📁 Step 3: Creating docs directory...${NC}"
mkdir -p docs
echo -e "${GREEN}✓ Docs directory ready${NC}"
echo ""

# Step 4: Check if develop branch exists
echo -e "${BLUE}🌿 Step 4: Checking branches...${NC}"
if git show-ref --verify --quiet refs/heads/develop; then
    echo -e "${GREEN}✓ develop branch already exists${NC}"
else
    echo -e "${YELLOW}⚠ develop branch doesn't exist${NC}"
    read -p "Do you want to create the develop branch? (y/n) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        git checkout -b develop
        git push -u origin develop
        git checkout main 2>/dev/null || git checkout master
        echo -e "${GREEN}✓ develop branch created and pushed${NC}"
    else
        echo -e "${YELLOW}⚠ Skipping develop branch creation${NC}"
    fi
fi
echo ""

# Step 5: Test configuration
echo -e "${BLUE}🧪 Step 5: Testing Semantic Release configuration...${NC}"
echo "Running dry-run to test configuration..."
npm run release:dry || echo -e "${YELLOW}⚠ Dry run failed - this is normal if you have no commits yet${NC}"
echo ""

# Summary
echo -e "${GREEN}✅ Setup Complete!${NC}"
echo ""
echo "📋 Next Steps:"
echo "1. Make sure you have a GitHub repository connected"
echo "2. Create a develop branch if you haven't: git checkout -b develop"
echo "3. Start making commits using conventional format:"
echo "   - feat: for new features"
echo "   - fix: for bug fixes"
echo "   - docs: for documentation"
echo ""
echo "📚 Documentation:"
echo "   - README.md - Quick start guide"
echo "   - docs/EXAMPLES.md - Practical examples"
echo ""
echo "🎯 Quick Commands:"
echo "   npm run release:dry  - Test release without publishing"
echo "   npm run release:dev  - Release on develop branch"
echo "   npm run release:prod - Release on main branch"
echo ""
echo -e "${GREEN}Happy releasing! 🎉${NC}"
