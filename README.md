# IBM i Member Sync Tool

A frictionless development workflow for IBM i RPGLE development with AI tools (Claude Code, Cursor, etc.)

## Overview

This tool syncs IBM i members (library/source file/member) with your local filesystem, enabling you to:
- Work on IBM i code with AI coding assistants
- Edit locally with full IDE features
- Sync back to IBM i and compile with one command
- Maintain your existing IBM i structure (libraries/source files/members)

## System Configuration

- **IBM i Host**: pub400.com
- **Library**: MSASHI1
- **Source File**: SMANSRC
- **Local Directory**: `~/ibmi-local`

## Prerequisites

- SSH access to IBM i system (pub400.com)
- SSH key authentication recommended (see setup below)
- macOS, Linux, or WSL on Windows
- VS Code (optional, but recommended)

## Installation

### 1. Copy Files

```bash
# Copy the sync script to your home directory
cp sync_ibmi.sh ~/sync_ibmi.sh
chmod +x ~/sync_ibmi.sh

# Create your workspace directory
mkdir -p ~/ibmi-workspace
cd ~/ibmi-workspace

# Copy VS Code configuration
cp -r .vscode ~/ibmi-workspace/.vscode
```

### 2. Configure SSH Key Authentication (Recommended)

```bash
# Generate SSH key if you don't have one
ssh-keygen -t rsa -b 4096

# Copy public key to IBM i
ssh-copy-id msashi1@pub400.com

# Test connection (should not ask for password)
ssh msashi1@pub400.com
```

### 3. Customize Configuration

Edit `~/sync_ibmi.sh` if needed:

```bash
IBMI_HOST="pub400.com"        # Your IBM i hostname
IBMI_USER="msashi1"           # Your IBM i username
LOCAL_DIR="$HOME/ibmi-local"  # Local directory for files
LIBRARY="MSASHI1"             # Your library name
SRCFILE="SMANSRC"             # Your source file name
```

### 4. Set Up VS Code Workspace

```bash
cd ~/ibmi-workspace

# Create symbolic link to local files
ln -s ~/ibmi-local ./src

# Open in VS Code
code .
```

### 5. Install VS Code Extensions (Optional but Recommended)

```bash
# IBM i development
code --install-extension halcyontechltd.code-for-ibmi

# Auto-save sync (optional)
code --install-extension emeraldwalk.RunOnSave
```

## Usage

### Command Line

```bash
# Download a member from IBM i
~/sync_ibmi.sh pull SMANSRC

# Upload a member to IBM i
~/sync_ibmi.sh push SMANSRC

# Upload and compile in one step
~/sync_ibmi.sh sync SMANSRC

# Compile only (without uploading)
~/sync_ibmi.sh compile SMANSRC

# List all members in source file
~/sync_ibmi.sh list

# Download ALL members
~/sync_ibmi.sh pull-all
```

### VS Code Integration

Once you open `~/ibmi-workspace` in VS Code:

**Keyboard Shortcuts:**
- `Cmd+Shift+B` - Sync and Compile (upload current file + compile)
- `Cmd+Shift+U` - Push Member (upload only)
- `Cmd+Shift+D` - Pull Member (download - will prompt for member name)
- `Cmd+Shift+L` - List Members

**Command Palette** (`Cmd+Shift+P`):
- Type "Tasks: Run Task"
- Choose from:
  - IBM i: Pull Member
  - IBM i: Push Member
  - IBM i: Sync and Compile
  - IBM i: Compile Only
  - IBM i: List Members
  - IBM i: Pull All Members

## Workflow Examples

### Basic Workflow

```bash
# 1. Pull member you want to work on
~/sync_ibmi.sh pull CUSTORD

# 2. Open in VS Code
code ~/ibmi-local/CUSTORD.rpgle

# 3. Edit with Claude Code, Cursor, or any AI tool
# Files are just local .rpgle files

# 4. When ready, sync back and compile
~/sync_ibmi.sh sync CUSTORD
# OR press Cmd+Shift+B in VS Code
```

### Working with AI Tools

```bash
# Pull your member
~/sync_ibmi.sh pull MYPROGRAM

# Use Claude Code
cd ~/ibmi-local
claude "refactor MYPROGRAM.rpgle to use modern error handling"

# Or use Cursor
cursor ~/ibmi-local/MYPROGRAM.rpgle

# Sync back when done
~/sync_ibmi.sh sync MYPROGRAM
```

### Multi-Member Project

```bash
# Download all members to work on
~/sync_ibmi.sh pull-all

# Work on multiple files
cd ~/ibmi-workspace
code .

# Edit src/PROGRAM1.rpgle, src/PROGRAM2.rpgle, etc.

# Sync individual files as needed
~/sync_ibmi.sh sync PROGRAM1
~/sync_ibmi.sh sync PROGRAM2
```

## Optional: Auto-Sync on Save

To automatically upload when you save a file:

1. Install the Run on Save extension:
   ```bash
   code --install-extension emeraldwalk.RunOnSave
   ```

2. Add to `~/ibmi-workspace/.vscode/settings.json`:
   ```json
   {
     "emeraldwalk.runonsave": {
       "commands": [
         {
           "match": "ibmi-local/.*\\.rpgle$",
           "cmd": "${userHome}/sync_ibmi.sh push ${fileBasenameNoExtension}",
           "silent": false
         }
       ]
     }
   }
   ```

## File Structure

```
~/
├── sync_ibmi.sh              # Main sync script
├── ibmi-local/               # Local copies of members
│   ├── SMANSRC.rpgle
│   ├── CUSTORD.rpgle
│   └── ...
└── ibmi-workspace/           # VS Code workspace
    ├── .vscode/
    │   ├── tasks.json        # Task definitions
    │   ├── settings.json     # Editor settings
    │   └── keybindings.json  # Keyboard shortcuts
    └── src/                  # Symlink to ~/ibmi-local
```

## Troubleshooting

### SSH Connection Issues

```bash
# Test SSH connection
ssh msashi1@pub400.com

# If it asks for password repeatedly, set up SSH keys
ssh-keygen -t rsa
ssh-copy-id msashi1@pub400.com
```

### Member Not Found

```bash
# List all members to verify name
~/sync_ibmi.sh list

# Check library and source file settings
grep -E "LIBRARY|SRCFILE" ~/sync_ibmi.sh
```

### Compilation Errors

```bash
# Compile without uploading to see errors
~/sync_ibmi.sh compile MYPROGRAM

# Or compile directly on IBM i
ssh msashi1@pub400.com
# Then run: CRTBNDRPG PGM(MSASHI1/MYPROGRAM) SRCFILE(MSASHI1/SMANSRC)
```

### Permission Issues

```bash
# Make sure script is executable
chmod +x ~/sync_ibmi.sh

# Check IBM i permissions
ssh msashi1@pub400.com
# Then run: DSPOBJAUT OBJ(MSASHI1/SMANSRC) OBJTYPE(*FILE)
```

## Tips & Best Practices

1. **Use SSH Keys** - Eliminates password prompts
2. **Pull Before Push** - Always sync down before making changes
3. **Test Compile** - Use `compile` command to check syntax before full sync
4. **Version Control** - Consider adding Git to `~/ibmi-local` for local version control
5. **Backup** - Keep backups of critical members before major changes

## Advanced Usage

### Custom Compile Commands

Edit the `compile_member()` function in `sync_ibmi.sh` for custom compile options:

```bash
compile_member() {
    MEMBER=$1
    # Example: Add custom compile parameters
    ssh "${IBMI_USER}@${IBMI_HOST}" "system \"CRTBNDRPG PGM(${LIBRARY}/${MEMBER}) SRCFILE(${LIBRARY}/${SRCFILE}) SRCMBR(${MEMBER}) DBGVIEW(*SOURCE) OPTION(*EVENTF)\" 2>&1"
}
```

### Multiple Source Files

To work with multiple source files, create separate config scripts:

```bash
# Copy and customize for each source file
cp ~/sync_ibmi.sh ~/sync_qrpglesrc.sh

# Edit ~/sync_qrpglesrc.sh
SRCFILE="QRPGLESRC"
```

### Integration with Git

```bash
cd ~/ibmi-local
git init
git add .
git commit -m "Initial commit of IBM i members"

# Now you have version control for your local copies
```

## Support & Feedback

For issues or questions:
- Check troubleshooting section above
- Review IBM i documentation
- Verify SSH connectivity to pub400.com

## License

Free to use and modify for your IBM i development needs.

---

**Happy IBM i Development! 🚀**
