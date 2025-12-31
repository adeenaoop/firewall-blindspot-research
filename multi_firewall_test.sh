#!/bin/bash
# run_all_tests.sh
# Master script to run all tests in sequence

set -e

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

LOG_FILE="master_execution_log.txt"

log() {
    echo -e "${GREEN}[$(date +%H:%M:%S)]${NC} $1" | tee -a "$LOG_FILE"
}

section() {
    echo -e "\n${BLUE}╔════════════════════════════════════════════════════╗${NC}"
    echo -e "${BLUE}║  $1${NC}"
    echo -e "${BLUE}╚════════════════════════════════════════════════════╝${NC}\n"
    echo "[$(date +%H:%M:%S)] ═══ $1 ═══" >> "$LOG_FILE"
}

# Start timer
START_TIME=$(date +%s)

section "PHASE 1: MULTI-FIREWALL TESTING"
log "Starting comprehensive firewall tests..."
log "Estimated time: 2-3 hours"

if [ -f "multi_firewall_test.sh" ]; then
    sudo bash multi_firewall_test.sh
    log "✓ Firewall tests complete"
else
    log "ERROR: multi_firewall_test. sh not found"
    exit 1
fi

section "PHASE 2: HTTP BYPASS DEMONSTRATION"
log "Testing HTTP service bypass through tunnels..."
log "Estimated time: 10-15 minutes"

if [ -f "http_bypass_demonstration.sh" ]; then
    sudo bash http_bypass_demonstration.sh
    log "✓ HTTP bypass tests complete"
else
    log "WARNING: http_bypass_demonstration.sh not found, skipping"
fi

section "PHASE 3: DATA ANALYSIS"
log "Analyzing results and generating LaTeX tables..."

if [ -f "results_analyzer. py" ]; then
    python3 results_analyzer.py
    log "✓ Analysis complete"
else
    log "ERROR: results_analyzer.py not found"
    exit 1
fi

section "PHASE 4: RESULTS SUMMARY"

# Calculate elapsed time
END_TIME=$(date +%s)
ELAPSED=$((END_TIME - START_TIME))
HOURS=$((ELAPSED / 3600))
MINUTES=$(((ELAPSED % 3600) / 60))

log "═══════════════════════════════════════════════════"
log "ALL TESTS COMPLETE!"
log "═══════════════════════════════════════════════════"
log "Total time elapsed: ${HOURS}h ${MINUTES}m"
log ""
log "Results location:"
log "  - Firewall tests: firewall_comparison_results/"
log "  - HTTP bypass:  http_bypass_results.txt"
log "  - LaTeX tables: latex_tables/"
log ""
log "Next steps for your paper:"
log "  1. Review:  latex_tables/analysis_report. txt"
log "  2. Copy LaTeX tables to your paper"
log "  3. Update methodology with multi-firewall approach"
log "  4. Add comparative analysis to results section"
log ""

# Generate quick statistics
echo ""
echo "═══════════════════════════════════════════════════"
echo "QUICK STATISTICS FOR YOUR PAPER"
echo "═══════════════════════════════════════════════════"

if [ -f "firewall_comparison_results/summary.csv" ]; then
    total=$(tail -n +2 firewall_comparison_results/summary.csv | wc -l)
    vulnerable=$(tail -n +2 firewall_comparison_results/summary. csv | grep "YES" | wc -l)
    echo "Firewalls tested: $total"
    echo "Vulnerable: $vulnerable"
    echo "Vulnerability rate: $((100 * vulnerable / total))%"
fi

echo ""
echo "Full execution log saved to: $LOG_FILE"
echo ""
