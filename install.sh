#!/bin/bash

# IBM i Sync Tool - Quick Installation Script

echo "═══════════════════════════════════════════════════════════"
echo "  IBM i Member Sync Tool - Installation"
echo "═══════════════════════════════════════════════════════════"
echo ""

# Check if we're in the right directory
if [ ! -f "sync_ibmi.sh" ]; then
    echo "❌ Error: sync_ibmi.sh not found in current directory"
    echo "Please run this script from the ibmi-sync-setup directory"
    exit 1
fi

# 1. Copy sync script to home directory
echo "📦 Installing sync script..."
cp sync_ibmi.sh ~/sync_ibmi.sh
chmod +x ~/sync_ibmi.sh
echo "✓ Installed ~/sync_ibmi.sh"

# 2. Create local directory for members
echo ""
echo "📁 Creating local directory..."
mkdir -p ~/ibmi-local
echo "✓ Created ~/ibmi-local"

# 3. Create workspace directory
echo ""
echo "📁 Creating workspace..."
mkdir -p ~/ibmi-workspace
echo "✓ Created ~/ibmi-workspace"

# 4. Copy VS Code configuration
echo ""
echo "⚙️  Installing VS Code configuration..."
cp -r .vscode ~/ibmi-workspace/.vscode
echo "✓ Copied .vscode configuration"

# 5. Create symbolic link
echo ""
echo "🔗 Creating symbolic link..."
cd ~/ibmi-workspace
ln -sf ~/ibmi-local ./src
echo "✓ Created ~/ibmi-workspace/src -> ~/ibmi-local"

# 6. Test SSH connection
echo ""
echo "🔐 Testing SSH connection to pub400.com..."
if ssh -o BatchMode=yes -o ConnectTimeout=5 msashi1@pub400.com "echo 'Connection successful'" 2>/dev/null; then
    echo "✓ SSH connection successful (using key authentication)"
else
    echo "⚠️  SSH connection requires password or key setup"
    echo "   Run: ssh-keygen -t rsa"
    echo "   Then: ssh-copy-id msashi1@pub400.com"
fi

# 7. Display next steps
echo ""
echo "═══════════════════════════════════════════════════════════"
echo "  Installation Complete! ✨"
echo "═══════════════════════════════════════════════════════════"
echo ""
echo "Next steps:"
echo ""
echo "1. Test the sync tool:"
echo "   ~/sync_ibmi.sh list"
echo ""
echo "2. Pull a member:"
echo "   ~/sync_ibmi.sh pull SMANSRC"
echo ""
echo "3. Open your workspace in VS Code:"
echo "   cd ~/ibmi-workspace && code ."
echo ""
echo "4. Read the full documentation:"
echo "   cat README.md"
echo ""
echo "Keyboard shortcuts in VS Code:"
echo "  Cmd+Shift+B - Sync and Compile"
echo "  Cmd+Shift+U - Push Member"
echo "  Cmd+Shift+D - Pull Member"
echo "  Cmd+Shift+L - List Members"
echo ""
echo "═══════════════════════════════════════════════════════════"
