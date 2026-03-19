# Terminal Shortcuts & Efficiency Guide (macOS + zsh)

## Cursor Movement

### Basic Navigation
| Shortcut | Action |
|----------|--------|
| `Ctrl + A` | Move to start of line |
| `Ctrl + E` | Move to end of line |
| `Ctrl + F` | Move forward one character |
| `Ctrl + B` | Move backward one character |
| `Option + →` | Move forward one word |
| `Option + ←` | Move backward one word |

### Alternative (may work in some terminals)
| Shortcut | Action |
|----------|--------|
| `Cmd + ←` | Move to start of line |
| `Cmd + →` | Move to end of line |

---

## Deleting Text

### Delete Characters
| Shortcut | Action |
|----------|--------|
| `Ctrl + D` | Delete character under cursor (forward delete) |
| `Delete` / `Backspace` | Delete character before cursor |
| `Fn + Delete` | Forward delete (on Mac keyboards without Del key) |

### Delete Words
| Shortcut | Action |
|----------|--------|
| `Option + Delete` | Delete word before cursor (backward) |
| `Option + D` | Delete word after cursor (forward) |
| `Ctrl + W` | Delete word before cursor (alternative) |

### Delete Lines
| Shortcut | Action |
|----------|--------|
| `Ctrl + U` | Delete from cursor to start of line |
| `Ctrl + K` | Delete from cursor to end of line |
| `Ctrl + C` | Clear entire line (cancel current command) |

---

## Cut, Copy, Paste (Kill & Yank)

| Shortcut | Action |
|----------|--------|
| `Ctrl + K` | Cut text from cursor to end of line |
| `Ctrl + U` | Cut text from cursor to start of line |
| `Ctrl + W` | Cut word before cursor |
| `Ctrl + Y` | Paste (yank) the last cut text |
| `Cmd + C` | Copy selected text |
| `Cmd + V` | Paste from clipboard |

---

## Command History

| Shortcut | Action |
|----------|--------|
| `↑` / `Ctrl + P` | Previous command in history |
| `↓` / `Ctrl + N` | Next command in history |
| `Ctrl + R` | Reverse search through history (type to search) |
| `Ctrl + G` | Exit history search |
| `!!` | Repeat last command |
| `!$` | Last argument of previous command |
| `!*` | All arguments of previous command |

### History Search Pro Tips
```bash
# Press Ctrl+R and start typing
(reverse-i-search)`doc`: cat CLAUDE_MASTERY_GUIDE.md

# Press Ctrl+R again to cycle through matches
# Press Enter to execute
# Press Ctrl+G to cancel
```

---

## Screen Control

| Shortcut | Action |
|----------|--------|
| `Ctrl + L` | Clear screen (keep current line) |
| `clear` command | Clear screen completely |
| `Ctrl + S` | Pause output (freeze screen) |
| `Ctrl + Q` | Resume output (unfreeze screen) |

---

## Process Control

| Shortcut | Action |
|----------|--------|
| `Ctrl + C` | Terminate current process (SIGINT) |
| `Ctrl + Z` | Suspend current process (background) |
| `Ctrl + D` | Exit current shell / EOF |
| `fg` | Bring suspended process to foreground |
| `bg` | Resume suspended process in background |

---

## zsh-Specific Features

### Directory Navigation
```bash
# Type directory name without 'cd'
/Users/kshitij.nawandar/projects  # Auto cd

# Use directory stack
cd -           # Go to previous directory
cd -2          # Go to 2nd previous directory
dirs -v        # View directory stack
```

### Auto-completion
| Shortcut | Action |
|----------|--------|
| `Tab` | Complete command/file/path |
| `Tab Tab` | Show all completions |
| `Ctrl + Space` | Accept completion (in some setups) |

### Glob Patterns
```bash
ls **/*.js           # Recursive glob
ls **/test/*.js      # Find test files recursively
rm !(*.js)           # Delete all except .js files (with extended_glob)
```

---

## Claude Code Specific

### In Chat Interface
| Action | How |
|--------|-----|
| Multi-line input | Press `Shift + Enter` for new line |
| Submit message | Press `Enter` |
| Interrupt generation | `Ctrl + C` |
| Exit Claude Code | `Ctrl + D` or type `exit` |

### Skills and Commands
```bash
/help              # Get help
/fast              # Toggle fast mode
/commit            # Git commit workflow
/<skill-name>      # Invoke any skill
```

---

## Advanced Editing Tricks

### Transpose (Swap)
| Shortcut | Action |
|----------|--------|
| `Ctrl + T` | Swap last two characters |
| `Esc + T` | Swap last two words |

### Case Conversion
| Shortcut | Action |
|----------|--------|
| `Esc + U` | Convert word to uppercase |
| `Esc + L` | Convert word to lowercase |
| `Esc + C` | Capitalize word |

### Repeat Commands
```bash
# Run previous command
!!

# Run previous command with sudo
sudo !!

# Replace text in previous command
^old^new
# Example: git comit -m "fix" → ^comit^commit

# Use previous command's last argument
mkdir new_folder
cd !$              # cd into new_folder
```

---

## Pro Workflow Tips

### 1. Quick Edits Mid-Command
```bash
# You typed: git comit -m "message"
# Cursor is at end

Ctrl + A           # Jump to start
→ → → → →          # Move to 'comit'
Option + →         # Or jump by word
# Fix the typo
```

### 2. Efficient Multi-Word Delete
```bash
# Delete last 3 words quickly
Option + Delete    # Delete word 1
Option + Delete    # Delete word 2
Option + Delete    # Delete word 3
```

### 3. Quick Line Clear
```bash
# Start over without pressing delete many times
Ctrl + U           # Clear entire line
```

### 4. Command Recall Workflow
```bash
Ctrl + R           # Open search
# Type: "docker"   # Find last docker command
Enter              # Execute it
```

### 5. Jump to Fix Typo
```bash
# Command: git push origin mian
#                         ^^^ typo is here

Ctrl + A           # Jump to start
Ctrl + → → → →     # Jump words to "mian"
# Or use Option + → on Mac
Delete Delete Delete Delete  # Delete "mian"
main               # Type correct word
```

---

## Common Patterns Cheat Sheet

```bash
# Navigation
Ctrl + A           # Start of line
Ctrl + E           # End of line
Option + ←/→       # Jump words

# Deletion
Option + Delete    # Delete last word
Ctrl + U           # Clear line before cursor
Ctrl + K           # Clear line after cursor

# History
Ctrl + R           # Search history
↑/↓                # Browse history
!!                 # Repeat last command

# Screen
Ctrl + L           # Clear screen
Ctrl + C           # Cancel/interrupt
Ctrl + D           # Exit shell
```

---

## Customization (Optional)

### Make zsh Even Better
```bash
# Install oh-my-zsh for better experience
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

# Useful plugins to add to ~/.zshrc:
plugins=(
  git
  zsh-autosuggestions
  zsh-syntax-highlighting
  history-substring-search
)
```

### Useful Aliases
Add to `~/.zshrc`:
```bash
alias ..='cd ..'
alias ...='cd ../..'
alias ll='ls -lah'
alias gs='git status'
alias gc='git commit'
alias gp='git push'
alias la='ls -A'
alias l='ls -CF'
```

---

## macOS Terminal App Specific

### Terminal.app Shortcuts
| Shortcut | Action |
|----------|--------|
| `Cmd + K` | Clear screen and scrollback |
| `Cmd + T` | New tab |
| `Cmd + W` | Close tab |
| `Cmd + N` | New window |
| `Cmd + + / -` | Increase/decrease font size |
| `Cmd + 0` | Reset font size |
| `Cmd + D` | Split pane vertically (in some terminals) |

---

## Practice Exercise

Try this workflow to build muscle memory:
```bash
1. Type: git status origin master
2. Ctrl + A          # Jump to start
3. Option + →        # Jump to "status"
4. Option + Delete   # Delete "status"
5. Type: push
6. Ctrl + E          # Jump to end
7. Option + Delete   # Delete "master"
8. Type: main
9. Enter

# You've transformed: git status origin master
#                 to: git push origin main
# Without retyping the whole thing!
```

---

**Remember:** These shortcuts work in most terminal environments and will dramatically speed up your command-line efficiency!