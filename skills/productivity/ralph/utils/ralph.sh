#!/bin/bash

# Ralph - Autonomous AI Coding Loop
# Implements user stories one at a time while you sleep
# Memory persists through: git commits, progress.txt, prd.json, AGENTS.md

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
NC='\033[0m' # No Color

# Default values
MAX_ITERATIONS=${1:-25}
STORIES_LIMIT=""
DRY_RUN=false
SKIP_PUSH=false
VERBOSE=false
BRANCH_OVERRIDE=""

# Parse arguments
while [[ $# -gt 0 ]]; do
    case $1 in
        --stories)
            STORIES_LIMIT="$2"
            shift 2
            ;;
        --dry-run)
            DRY_RUN=true
            shift
            ;;
        --skip-push)
            SKIP_PUSH=true
            shift
            ;;
        --verbose)
            VERBOSE=true
            shift
            ;;
        --branch)
            BRANCH_OVERRIDE="$2"
            shift 2
            ;;
        --help|-h)
            echo "Ralph - Autonomous AI Coding Loop"
            echo ""
            echo "Usage: ./ralph.sh [max_iterations] [options]"
            echo ""
            echo "Options:"
            echo "  --stories N     Only implement N stories, then stop"
            echo "  --dry-run       Show what would be done without executing"
            echo "  --branch NAME   Override branch from prd.json"
            echo "  --skip-push     Don't push to remote when complete"
            echo "  --verbose       Show detailed output"
            echo "  --help          Show this help message"
            echo ""
            echo "Example:"
            echo "  ./ralph.sh 50 --stories 3 --verbose"
            exit 0
            ;;
        *)
            if [[ $1 =~ ^[0-9]+$ ]]; then
                MAX_ITERATIONS=$1
            fi
            shift
            ;;
    esac
done

# Check prerequisites
check_prerequisites() {
    echo -e "${BLUE}Checking prerequisites...${NC}"

    # Check for jq
    if ! command -v jq &> /dev/null; then
        echo -e "${RED}Error: jq is required but not installed.${NC}"
        echo "Install with: brew install jq (macOS) or apt-get install jq (Linux)"
        exit 1
    fi

    # Check for prd.json
    if [ ! -f "prd.json" ]; then
        echo -e "${RED}Error: prd.json not found in current directory.${NC}"
        echo "Run '/ralph init' to create the required files."
        exit 1
    fi

    # Check for progress.txt
    if [ ! -f "progress.txt" ]; then
        echo -e "${YELLOW}Warning: progress.txt not found. Creating empty file.${NC}"
        touch progress.txt
    fi

    # Check for prompt.md
    if [ ! -f "prompt.md" ]; then
        echo -e "${RED}Error: prompt.md not found in current directory.${NC}"
        echo "Run '/ralph init' to create the required files."
        exit 1
    fi

    echo -e "${GREEN}Prerequisites check passed.${NC}"
}

# Get branch name
get_branch() {
    if [ -n "$BRANCH_OVERRIDE" ]; then
        echo "$BRANCH_OVERRIDE"
    else
        jq -r '.branchName' prd.json
    fi
}

# Count remaining stories
count_remaining() {
    jq '[.userStories[] | select(.passes == false)] | length' prd.json
}

# Get next story
get_next_story() {
    jq -r '.userStories | map(select(.passes == false)) | sort_by(.priority) | .[0] | "\(.id): \(.title)"' prd.json
}

# Setup branch
setup_branch() {
    local BRANCH=$(get_branch)
    echo -e "${BLUE}Setting up branch: ${BRANCH}${NC}"

    if $DRY_RUN; then
        echo "[DRY RUN] Would checkout/create branch: $BRANCH"
        return
    fi

    # Try to checkout main/master and pull
    git checkout main 2>/dev/null || git checkout master 2>/dev/null || true
    git pull 2>/dev/null || true

    # Create or checkout the feature branch
    git checkout -b "$BRANCH" 2>/dev/null || git checkout "$BRANCH" 2>/dev/null || true
    git pull 2>/dev/null || true

    echo -e "${GREEN}Branch ready: $(git branch --show-current)${NC}"
}

# Run single iteration
run_iteration() {
    local iteration=$1
    local next_story=$(get_next_story)

    echo -e "${PURPLE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${PURPLE}  ITERATION $iteration of $MAX_ITERATIONS${NC}"
    echo -e "${PURPLE}  Next: $next_story${NC}"
    echo -e "${PURPLE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"

    if $DRY_RUN; then
        echo "[DRY RUN] Would run Claude agent with prompt.md"
        return 0
    fi

    # Run Claude Code with the prompt
    # The agent reads prompt.md which contains all instructions
    cat prompt.md | claude --dangerously-skip-permissions --print 2>&1 | tee "ralph_iteration_${iteration}.log"

    local exit_code=${PIPESTATUS[1]}

    if [ $exit_code -ne 0 ]; then
        echo -e "${YELLOW}Warning: Agent exited with code $exit_code${NC}"
    fi

    return 0
}

# Main loop
main() {
    echo ""
    echo -e "${GREEN}╔══════════════════════════════════════════════════════════════╗${NC}"
    echo -e "${GREEN}║                                                              ║${NC}"
    echo -e "${GREEN}║   🤖 RALPH - Autonomous AI Coding Loop                      ║${NC}"
    echo -e "${GREEN}║                                                              ║${NC}"
    echo -e "${GREEN}╚══════════════════════════════════════════════════════════════╝${NC}"
    echo ""

    check_prerequisites

    local BRANCH=$(get_branch)
    local remaining=$(count_remaining)
    local completed=0

    echo -e "${BLUE}Branch: ${BRANCH}${NC}"
    echo -e "${BLUE}Max iterations: ${MAX_ITERATIONS}${NC}"
    echo -e "${BLUE}Stories remaining: ${remaining}${NC}"
    if [ -n "$STORIES_LIMIT" ]; then
        echo -e "${BLUE}Story limit: ${STORIES_LIMIT}${NC}"
    fi
    echo ""

    if [ "$remaining" -eq 0 ]; then
        echo -e "${GREEN}All stories already complete! Nothing to do.${NC}"
        exit 0
    fi

    setup_branch

    echo ""
    echo -e "${YELLOW}Starting Ralph loop in 5 seconds... (Ctrl+C to cancel)${NC}"
    sleep 5

    for ((i=1; i<=MAX_ITERATIONS; i++)); do
        # Check if all stories are done
        remaining=$(count_remaining)
        if [ "$remaining" -eq 0 ]; then
            echo ""
            echo -e "${GREEN}╔══════════════════════════════════════════════════════════════╗${NC}"
            echo -e "${GREEN}║  ✅ ALL STORIES COMPLETE!                                    ║${NC}"
            echo -e "${GREEN}║  Ralph finished ${completed} stories in ${i} iterations        ║${NC}"
            echo -e "${GREEN}╚══════════════════════════════════════════════════════════════╝${NC}"
            break
        fi

        # Check story limit
        if [ -n "$STORIES_LIMIT" ] && [ "$completed" -ge "$STORIES_LIMIT" ]; then
            echo ""
            echo -e "${YELLOW}Story limit (${STORIES_LIMIT}) reached. Stopping.${NC}"
            break
        fi

        # Run iteration
        run_iteration $i

        # Check if a story was completed this iteration
        local new_remaining=$(count_remaining)
        if [ "$new_remaining" -lt "$remaining" ]; then
            completed=$((completed + remaining - new_remaining))
            echo -e "${GREEN}Story completed! Total: ${completed}${NC}"
        fi

        # Small delay between iterations
        sleep 2
    done

    echo ""
    echo -e "${BLUE}Final status:${NC}"
    echo "  - Iterations run: $i"
    echo "  - Stories completed: $completed"
    echo "  - Stories remaining: $(count_remaining)"

    # Push if requested
    if ! $SKIP_PUSH && ! $DRY_RUN; then
        echo ""
        echo -e "${BLUE}Pushing to remote...${NC}"
        git push --set-upstream origin "$(get_branch)" 2>/dev/null || echo -e "${YELLOW}Push failed or remote not configured${NC}"
    fi

    echo ""
    echo -e "${GREEN}Ralph complete. Review git history and test manually.${NC}"
}

# Run main
main
