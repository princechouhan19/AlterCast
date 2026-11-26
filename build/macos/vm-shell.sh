#!/bin/bash
# ==============================================================================
# AlterCast - macOS Lima VM Shell Access Script
# Instantly drops the developer into the Ubuntu guest VM at /work/AlterCast.
# ==============================================================================
set -euo pipefail

# Verify that lima is installed on the host
if ! command -v limactl &>/dev/null; then
    printf "\033[0;31mError: limactl is not installed on your Mac.\033[0m\n" >&2
    printf "Please run: \033[0;32mbrew install lima\033[0m\n\n" >&2
    exit 1
fi

# Check if the VM is running
VM_STATUS=$(limactl list altercast --format '{{.Status}}' 2>/dev/null || echo "")

if [[ "$VM_STATUS" != "Running" ]]; then
    printf "\033[0;33mWarning: Lima VM 'altercast' is not running (status: '%s'). Starting it...\033[0m\n" "$VM_STATUS"
    limactl start altercast
fi

printf "\033[0;32mEntering Lima VM 'altercast' at /work/AlterCast. Type 'exit' to return to macOS.\033[0m\n\n"

# Shell into the VM and automatically change directory to the mounted repository root
limactl shell altercast bash -c "cd /work/AlterCast && exec bash"
