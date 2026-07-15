# opencode-dotfiles

Personal opencode configuration with LangChain documentation MCP server.

## What's Included

```
config/
├── opencode.json                    # Global config with LangChain docs MCP
└── skill(s)/
    └── langchain-docs/
        └── SKILL.md                 # Skill for proactive docs usage
```

## Quick Setup

### Option 1: Run the setup script (recommended)

```powershell
git clone https://github.com/lavishlyinspired/opencode-dotfiles.git ~/opencode-dotfiles
cd ~/opencode-dotfiles
.\setup.ps1
```

### Option 2: Manual symlink setup

```powershell
git clone https://github.com/lavishlyinspired/opencode-dotfiles.git ~/opencode-dotfiles

# Create directories
New-Item -ItemType Directory -Path "$env:USERPROFILE\.config\opencode" -Force

# Copy files
Copy-Item -Path "$env:USERPROFILE\opencode-dotfiles\config\opencode.json" -Destination "$env:USERPROFILE\.config\opencode\opencode.json"
Copy-Item -Path "$env:USERPROFILE\opencode-dotfiles\config\skill(s)" -Destination "$env:USERPROFILE\.config\opencode\skill(s)" -Recurse
```

## Adding New Config

1. Edit files in `config/`
2. Commit and push
3. On other machines, pull and re-run `setup.ps1`

## Updating

```powershell
cd ~/opencode-dotfiles
git pull
.\setup.ps1
```
