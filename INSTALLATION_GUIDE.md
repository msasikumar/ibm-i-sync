# IBM i Sync Setup - Complete Package

## 📦 What's Included

This package contains everything you need for frictionless IBM i development with AI tools.

### Core Files

1. **sync_ibmi.sh** - Main sync script
   - Syncs members between IBM i and local filesystem
   - Supports pull, push, compile, and sync operations
   - Pre-configured for pub400.com / MSASHI1 / SMANSRC

2. **install.sh** - One-command installation
   - Copies files to correct locations
   - Sets up directory structure
   - Tests SSH connection
   - Shows next steps

### VS Code Configuration

3. **.vscode/tasks.json** - Task definitions
   - Pull Member
   - Push Member
   - Sync and Compile
   - Compile Only
   - List Members
   - Pull All Members

4. **.vscode/settings.json** - Editor settings
   - File associations for RPGLE/SQLRPGLE
   - Tab settings
   - Rulers at 80/100 columns

5. **.vscode/keybindings.json** - Keyboard shortcuts
   - Cmd+Shift+B: Sync and Compile
   - Cmd+Shift+U: Push Member
   - Cmd+Shift+D: Pull Member
   - Cmd+Shift+L: List Members

### Documentation

6. **README.md** - Complete documentation
   - Installation instructions
   - Usage examples
   - Workflow guides
   - Troubleshooting
   - Advanced usage

7. **QUICK_REFERENCE.md** - Cheat sheet
   - Quick commands
   - Keyboard shortcuts
   - Common workflows
   - Tips and tricks

### Additional Files

8. **config.example** - Configuration template
   - Shows all customizable options
   - Multiple environment examples
   - Compile option examples

9. **.gitignore** - Git ignore rules
   - Excludes temporary files
   - Includes VS Code settings

## 🚀 Installation

### Quick Start (3 steps)

```bash
# 1. Extract and navigate
cd ibmi-sync-setup

# 2. Run installer
./install.sh

# 3. Test it
~/sync_ibmi.sh pull SMANSRC
```

### What the Installer Does

- ✅ Copies `sync_ibmi.sh` to `~/sync_ibmi.sh`
- ✅ Creates `~/ibmi-local/` directory
- ✅ Creates `~/ibmi-workspace/` directory
- ✅ Copies VS Code configuration to workspace
- ✅ Creates symbolic link `~/ibmi-workspace/src` → `~/ibmi-local`
- ✅ Tests SSH connection to pub400.com

## 📂 Directory Structure After Installation

```
~/
├── sync_ibmi.sh              # Main sync script
├── ibmi-local/               # Local copies of members
│   └── [your .rpgle files]
└── ibmi-workspace/           # VS Code workspace
    ├── .vscode/
    │   ├── tasks.json
    │   ├── settings.json
    │   └── keybindings.json
    └── src/                  # → ~/ibmi-local
```

## 🎯 Your New Workflow

### Daily Development

```bash
# Morning: Pull the member you're working on
~/sync_ibmi.sh pull MYPROGRAM

# Open in VS Code
cd ~/ibmi-workspace && code .

# Edit src/MYPROGRAM.rpgle with AI assistance
# Use Claude Code, Cursor, or any editor

# Throughout the day: Sync and compile
Press Cmd+Shift+B
# or
~/sync_ibmi.sh sync MYPROGRAM
```

### Working with AI Tools

```bash
# Pull member
~/sync_ibmi.sh pull CUSTORD

# Use with Claude Code
cd ~/ibmi-local
claude "add error handling to CUSTORD.rpgle"

# Or with Cursor
cursor ~/ibmi-local/CUSTORD.rpgle

# Sync back
~/sync_ibmi.sh sync CUSTORD
```

## ⚡ Key Features

- ✅ **Frictionless**: One command to sync and compile
- ✅ **AI-Ready**: Local files work with Claude Code, Cursor, etc.
- ✅ **VS Code Integration**: Keyboard shortcuts for common tasks
- ✅ **Preserves Structure**: Maintains IBM i library/member structure
- ✅ **No Learning Curve**: Uses familiar SSH/SCP commands
- ✅ **Flexible**: Works with existing Code for IBM i plugin

## 🔧 Customization

### Change IBM i Connection

Edit `~/sync_ibmi.sh`:
```bash
IBMI_HOST="your-host.com"
IBMI_USER="yourusername"
LIBRARY="YOURLIB"
SRCFILE="YOURSRCPF"
```

### Add Auto-Compile Options

Edit the `compile_member()` function:
```bash
compile_member() {
    MEMBER=$1
    ssh "${IBMI_USER}@${IBMI_HOST}" "system \"CRTBNDRPG PGM(${LIBRARY}/${MEMBER}) SRCFILE(${LIBRARY}/${SRCFILE}) SRCMBR(${MEMBER}) DBGVIEW(*SOURCE) OPTION(*EVENTF)\" 2>&1"
}
```

### Multiple Environments

Create separate config files:
```bash
cp config.example config.dev
cp config.example config.prod

# Edit each config with different settings
# Use with: ~/sync_ibmi.sh -c config.dev pull MEMBER
```

## 📚 Documentation

- **README.md** - Read this first for complete setup guide
- **QUICK_REFERENCE.md** - Keep this handy for daily use
- **config.example** - Reference for customization options

## 💡 Pro Tips

1. **Set up SSH keys** for passwordless operation:
   ```bash
   ssh-keygen -t rsa
   ssh-copy-id msashi1@pub400.com
   ```

2. **Use Git for version control** in `~/ibmi-local`:
   ```bash
   cd ~/ibmi-local
   git init
   git add .
   git commit -m "Initial commit"
   ```

3. **Pull all members at start of day**:
   ```bash
   ~/sync_ibmi.sh pull-all
   ```

4. **Test compile before syncing**:
   ```bash
   ~/sync_ibmi.sh compile MYPROGRAM  # See errors
   ~/sync_ibmi.sh push MYPROGRAM     # If OK, upload
   ```

## 🆘 Need Help?

1. Read **README.md** for detailed documentation
2. Check **QUICK_REFERENCE.md** for commands
3. Review troubleshooting section in README.md

## 🎉 You're All Set!

This package gives you everything needed for modern IBM i development with AI tools. No more manual FTP, no more download-edit-upload cycles. Just code, sync, and compile.

**Next Step**: Run `./install.sh` and start coding!

---

**Package Contents**: 9 files
**Configuration**: pub400.com | MSASHI1/SMANSRC  
**Last Updated**: January 2026
