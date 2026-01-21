# IBM i Sync Tool - Quick Reference

## 🚀 Quick Start

```bash
# Install
./install.sh

# Pull member
~/sync_ibmi.sh pull SMANSRC

# Open in VS Code
cd ~/ibmi-workspace && code .

# Sync and compile
~/sync_ibmi.sh sync SMANSRC
```

## 📋 Commands

| Command | Description |
|---------|-------------|
| `~/sync_ibmi.sh pull MEMBER` | Download member from IBM i |
| `~/sync_ibmi.sh push MEMBER` | Upload member to IBM i |
| `~/sync_ibmi.sh sync MEMBER` | Upload and compile |
| `~/sync_ibmi.sh compile MEMBER` | Compile only (no upload) |
| `~/sync_ibmi.sh list` | List all members |
| `~/sync_ibmi.sh pull-all` | Download all members |

## ⌨️ VS Code Shortcuts

| Shortcut | Action |
|----------|--------|
| `Cmd+Shift+B` | Sync and Compile |
| `Cmd+Shift+U` | Push Member |
| `Cmd+Shift+D` | Pull Member |
| `Cmd+Shift+L` | List Members |

## 📁 File Locations

- **Sync script**: `~/sync_ibmi.sh`
- **Local files**: `~/ibmi-local/`
- **Workspace**: `~/ibmi-workspace/`
- **VS Code config**: `~/ibmi-workspace/.vscode/`

## 🔧 Configuration

Edit `~/sync_ibmi.sh` to change:
- IBM i hostname
- Username
- Library name
- Source file name
- Local directory

## 💡 Common Workflows

### Basic Edit
```bash
~/sync_ibmi.sh pull MYPROGRAM
code ~/ibmi-local/MYPROGRAM.rpgle
# ... make changes ...
~/sync_ibmi.sh sync MYPROGRAM
```

### AI-Assisted Coding
```bash
~/sync_ibmi.sh pull MYPROGRAM
cd ~/ibmi-local
cursor MYPROGRAM.rpgle
# or
claude "refactor MYPROGRAM.rpgle"
~/sync_ibmi.sh sync MYPROGRAM
```

### Work on Multiple Files
```bash
~/sync_ibmi.sh pull-all
cd ~/ibmi-workspace && code .
# Edit multiple files in src/
# Press Cmd+Shift+B to sync each file
```

## 🆘 Troubleshooting

### Can't connect
```bash
ssh msashi1@pub400.com  # Test connection
ssh-copy-id msashi1@pub400.com  # Setup key auth
```

### Member not found
```bash
~/sync_ibmi.sh list  # List all members
```

### Compile errors
```bash
~/sync_ibmi.sh compile MYPROGRAM  # See full error output
```

## 🎯 Tips

- ✅ Set up SSH keys for passwordless operation
- ✅ Pull before making changes
- ✅ Test compile before full sync
- ✅ Use Git in ~/ibmi-local for version control
- ✅ Keep backups of critical members

---

**Configuration**: pub400.com | MSASHI1/SMANSRC
