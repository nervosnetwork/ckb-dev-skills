#!/bin/bash
#
# Nervos Talk Forum Helper Script
# Simplifies common forum operations
#

set -e

PROXY_URL="${HTTPS_PROXY:-http://127.0.0.1:10870}"
FORUM_URL="https://talk.nervos.org"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

log_info() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

log_warn() {
    echo -e "${YELLOW}[WARN]${NC} $1"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if proxy is needed
check_proxy() {
    log_info "Checking forum accessibility..."
    if curl -s --max-time 5 "$FORUM_URL" > /dev/null 2>&1; then
        log_info "Forum is accessible without proxy"
        USE_PROXY=false
    elif env https_proxy="$PROXY_URL" curl -s --max-time 5 "$FORUM_URL" > /dev/null 2>&1; then
        log_info "Forum requires proxy ($PROXY_URL)"
        USE_PROXY=true
    else
        log_error "Cannot reach forum. Please check network connection."
        exit 1
    fi
}

# Fetch post content via proxy
fetch_post() {
    local post_url="$1"
    log_info "Fetching post content..."
    
    if [ "$USE_PROXY" = true ]; then
        env https_proxy="$PROXY_URL" http_proxy="$PROXY_URL" \
            curl -sL --max-time 15 "$post_url" 2>/dev/null
    else
        curl -sL --max-time 15 "$post_url" 2>/dev/null
    fi
}

# Extract post title from HTML
extract_title() {
    local html="$1"
    echo "$html" | grep -oE '<title>[^<]+</title>' | sed 's/<title>//;s/<\/title>//' | head -1
}

# Extract post content (basic)
extract_content() {
    local html="$1"
    # Extract first 500 chars of main content area
    echo "$html" | grep -oE '<div itemprop=.text.>.*' | head -c 500
}

# Usage information
usage() {
    cat << EOF
Nervos Talk Forum Helper

Usage: $0 [command] [options]

Commands:
    check           Check forum accessibility
    fetch [url]     Fetch and display post content
    help            Show this help message

Environment Variables:
    HTTPS_PROXY     Proxy URL for accessing forum (default: http://127.0.0.1:10870)

Examples:
    $0 check
    $0 fetch https://talk.nervos.org/t/idea-hunt-help-ai-agent-find-cool-ckb-fiber-web5-use-cases-ai-agent/9968

EOF
}

# Main command handler
case "${1:-}" in
    check)
        check_proxy
        ;;
    fetch)
        if [ -z "$2" ]; then
            log_error "Please provide a post URL"
            usage
            exit 1
        fi
        check_proxy
        HTML=$(fetch_post "$2")
        TITLE=$(extract_title "$HTML")
        log_info "Post Title: $TITLE"
        echo "---"
        extract_content "$HTML"
        ;;
    help|--help|-h)
        usage
        ;;
    *)
        log_error "Unknown command: ${1:-}"
        usage
        exit 1
        ;;
esac
