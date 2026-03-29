#!/bin/bash

# Environment check script for github-deploy-vercel skill
# Run this to verify all prerequisites are met

echo "🔍 Checking environment for github-deploy-vercel skill..."
echo ""

# Color codes
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

check_command() {
    if command -v "$1" &> /dev/null; then
        version=$(eval "$1 --version" 2>/dev/null | head -1)
        echo "${GREEN}✓${NC} $1: $version"
        return 0
    else
        echo "${RED}✗${NC} $1: not installed"
        return 1
    fi
}

check_auth() {
    case "$1" in
        "gh")
            if gh auth status 2>&1 | grep -q "Logged in"; then
                user=$(gh auth status 2>&1 | grep "account" | sed 's/.*account \([^ ]*\).*/\1/')
                echo "${GREEN}✓${NC} GitHub CLI: authenticated as $user"
            else
                echo "${YELLOW}⚠${NC} GitHub CLI: not authenticated (run: gh auth login)"
            fi
            ;;
        "vercel")
            if vercel whoami 2>&1 | grep -q "{" || vercel whoami 2>&1 | grep -qv "credentials"; then
                user=$(vercel whoami 2>&1 | tail -1)
                echo "${GREEN}✓${NC} Vercel CLI: authenticated as $user"
            else
                echo "${YELLOW}⚠${NC} Vercel CLI: not authenticated (run: vercel login)"
            fi
            ;;
    esac
}

# Check commands
echo "📦 Required Tools:"
check_command "node"
check_command "npm"
check_command "git"
check_command "gh"
check_command "vercel"

echo ""
echo "🔐 Authentication Status:"
check_auth "gh"
check_auth "vercel"

echo ""
echo "💡 Tips:"
echo "   - Install missing tools: brew install gh && npm install -g vercel"
echo "   - Authenticate: gh auth login && vercel login"