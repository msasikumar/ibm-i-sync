#!/bin/bash

# IBM i Member Sync Tool
# Syncs members between IBM i (pub400.com) and local filesystem

IBMI_HOST="pub400.com"
IBMI_USER="msashi1"  # Change this to your username
LOCAL_DIR="$HOME/ibmi-local"
LIBRARY="MSASHI1"
SRCFILE="SMANSRC"

# Create local directory if it doesn't exist
mkdir -p "$LOCAL_DIR"

# Function to download a member from IBM i
download_member() {
    MEMBER=$1
    echo "Downloading $LIBRARY/$SRCFILE($MEMBER)..."
    
    # Copy member to IFS temp location
    ssh "${IBMI_USER}@${IBMI_HOST}" "system \"CPYTOSTMF FROMMBR('/QSYS.LIB/${LIBRARY}.LIB/${SRCFILE}.FILE/${MEMBER}.MBR') TOSTMF('/tmp/${MEMBER}.rpgle') STMFOPT(*REPLACE)\" 2>&1"
    
    if [ $? -eq 0 ]; then
        # Download from IFS to local
        scp "${IBMI_USER}@${IBMI_HOST}:/tmp/${MEMBER}.rpgle" "${LOCAL_DIR}/${MEMBER}.rpgle"
        echo "✓ Downloaded to ${LOCAL_DIR}/${MEMBER}.rpgle"
    else
        echo "✗ Error downloading member"
        exit 1
    fi
}

# Function to upload a member to IBM i
upload_member() {
    MEMBER=$1
    echo "Uploading $MEMBER to $LIBRARY/$SRCFILE..."
    
    # Upload to IFS temp location
    scp "${LOCAL_DIR}/${MEMBER}.rpgle" "${IBMI_USER}@${IBMI_HOST}:/tmp/${MEMBER}.rpgle"
    
    if [ $? -eq 0 ]; then
        # Copy from IFS to member
        ssh "${IBMI_USER}@${IBMI_HOST}" "system \"CPYFRMSTMF FROMSTMF('/tmp/${MEMBER}.rpgle') TOMBR('/QSYS.LIB/${LIBRARY}.LIB/${SRCFILE}.FILE/${MEMBER}.MBR') MBROPT(*REPLACE)\" 2>&1"
        echo "✓ Uploaded to $LIBRARY/$SRCFILE($MEMBER)"
    else
        echo "✗ Error uploading member"
        exit 1
    fi
}

# Function to compile a member on IBM i
compile_member() {
    MEMBER=$1
    echo "Compiling $LIBRARY/$MEMBER..."
    
    ssh "${IBMI_USER}@${IBMI_HOST}" "system \"CRTBNDRPG PGM(${LIBRARY}/${MEMBER}) SRCFILE(${LIBRARY}/${SRCFILE}) SRCMBR(${MEMBER})\" 2>&1"
    
    if [ $? -eq 0 ]; then
        echo "✓ Compiled successfully"
    else
        echo "✗ Compilation errors - check output above"
    fi
}

# Function to list members in source file
list_members() {
    echo "Members in $LIBRARY/$SRCFILE:"
    ssh "${IBMI_USER}@${IBMI_HOST}" "system \"DSPFD FILE(${LIBRARY}/${SRCFILE}) TYPE(*MBRLIST)\" 2>&1" | grep -A 100 "Member"
}

# Function to pull all members
pull_all() {
    echo "Fetching list of members..."
    MEMBERS=$(ssh "${IBMI_USER}@${IBMI_HOST}" "system \"DSPFD FILE(${LIBRARY}/${SRCFILE}) TYPE(*MBRLIST)\" 2>&1" | grep -E "^\s+[A-Z0-9]+" | awk '{print $1}')
    
    for MEMBER in $MEMBERS; do
        download_member "$MEMBER"
    done
}

# Parse command line arguments
case "$1" in
    pull)
        if [ -z "$2" ]; then
            echo "Usage: $0 pull MEMBER"
            exit 1
        fi
        download_member "$2"
        ;;
    push)
        if [ -z "$2" ]; then
            echo "Usage: $0 push MEMBER"
            exit 1
        fi
        upload_member "$2"
        ;;
    compile)
        if [ -z "$2" ]; then
            echo "Usage: $0 compile MEMBER"
            exit 1
        fi
        compile_member "$2"
        ;;
    sync)
        if [ -z "$2" ]; then
            echo "Usage: $0 sync MEMBER"
            exit 1
        fi
        upload_member "$2"
        compile_member "$2"
        ;;
    list)
        list_members
        ;;
    pull-all)
        pull_all
        ;;
    *)
        echo "═══════════════════════════════════════════════════════════"
        echo "  IBM i Member Sync Tool"
        echo "═══════════════════════════════════════════════════════════"
        echo "Connected to: $IBMI_HOST ($LIBRARY/$SRCFILE)"
        echo "Local directory: $LOCAL_DIR"
        echo ""
        echo "Usage: $0 {pull|push|compile|sync|list|pull-all} [MEMBER]"
        echo ""
        echo "Commands:"
        echo "  pull MEMBER    - Download member to local directory"
        echo "  push MEMBER    - Upload member from local directory"
        echo "  compile MEMBER - Compile member on IBM i"
        echo "  sync MEMBER    - Upload and compile in one step"
        echo "  list           - List all members in source file"
        echo "  pull-all       - Download all members"
        echo ""
        echo "Examples:"
        echo "  $0 pull SMANSRC"
        echo "  $0 push SMANSRC"
        echo "  $0 sync SMANSRC"
        echo "  $0 pull-all"
        echo "═══════════════════════════════════════════════════════════"
        exit 1
esac
