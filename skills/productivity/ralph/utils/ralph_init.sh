#!/bin/bash

# Ralph Init - Set up Ralph files in current project

SKILL_DIR="$HOME/.claude/skills/ralph"
TEMPLATE_DIR="$SKILL_DIR/templates"

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${GREEN}╔══════════════════════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║  🤖 Ralph Init - Setting up autonomous coding loop          ║${NC}"
echo -e "${GREEN}╚══════════════════════════════════════════════════════════════╝${NC}"
echo ""

# Check if in git repo
if ! git rev-parse --is-inside-work-tree > /dev/null 2>&1; then
    echo -e "${YELLOW}Warning: Not in a git repository. Ralph works best with git.${NC}"
    read -p "Continue anyway? (y/n) " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        exit 1
    fi
fi

# Copy templates
echo -e "${BLUE}Creating Ralph files...${NC}"

if [ -f "prd.json" ]; then
    echo "  - prd.json already exists, skipping"
else
    cp "$TEMPLATE_DIR/prd.json" .
    echo "  - Created prd.json"
fi

if [ -f "progress.txt" ]; then
    echo "  - progress.txt already exists, skipping"
else
    cp "$TEMPLATE_DIR/progress.txt" .
    echo "  - Created progress.txt"
fi

if [ -f "prompt.md" ]; then
    echo "  - prompt.md already exists, skipping"
else
    cp "$TEMPLATE_DIR/prompt.md" .
    echo "  - Created prompt.md"
fi

if [ -f "AGENTS.md" ]; then
    echo "  - AGENTS.md already exists, skipping"
else
    cp "$TEMPLATE_DIR/AGENTS.md" .
    echo "  - Created AGENTS.md"
fi

if [ -f "ralph.sh" ]; then
    echo "  - ralph.sh already exists, skipping"
else
    cp "$SKILL_DIR/utils/ralph.sh" .
    chmod +x ralph.sh
    echo "  - Created ralph.sh (executable)"
fi

echo ""
echo -e "${GREEN}Ralph initialized!${NC}"
echo ""
echo "Next steps:"
echo "  1. Edit prd.json with your user stories"
echo "  2. Edit progress.txt with your project context"
echo "  3. Run: ./ralph.sh"
echo ""
echo "Tips:"
echo "  - Keep stories SMALL (one context window each)"
echo "  - Be EXPLICIT in acceptance criteria"
echo "  - Monitor first few iterations manually"
echo ""
