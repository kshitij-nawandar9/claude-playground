# Claude Code Mastery Guide

## Quick Start: Essential Commands

### Slash Commands (/)
- `/help` - Get help with Claude Code
- `/fast` - Toggle fast mode (same Opus 4.6 model, faster output)
- `/commit` - Create a git commit with changes
- Skills can be invoked with `/<skill-name>` (e.g., `/simplify`, `/claude-api`)

### Core Philosophy
Claude Code is built around **specialized tools** rather than shell commands. This allows better transparency and review of actions.

---

## Tool Priority: Use Dedicated Tools First

### ❌ AVOID using Bash for these:
```bash
# DON'T do this:
cat file.txt              # ❌ Use Read tool instead
sed -i 's/old/new/' file  # ❌ Use Edit tool instead
echo "content" > file     # ❌ Use Write tool instead
find . -name "*.js"       # ❌ Use Glob tool instead
grep -r "pattern" .       # ❌ Use Grep tool instead
```

### ✅ USE dedicated tools:
- **Read** - Reading files (replaces `cat`, `head`, `tail`)
- **Edit** - Modifying existing files (replaces `sed`, `awk`)
- **Write** - Creating new files (replaces `echo >`, `cat > file`)
- **Glob** - Finding files by pattern (replaces `find`, `ls`)
- **Grep** - Searching file contents (replaces `grep`, `rg`)
- **Bash** - Reserved for actual shell commands (npm install, git commands, etc.)

---

## Efficient Search Patterns

### Simple, Directed Searches
When you know what you're looking for:
```
"Find all TypeScript files in src/"
→ Claude uses Glob with pattern "src/**/*.ts"

"Search for function 'handleSubmit'"
→ Claude uses Grep with pattern "handleSubmit"
```

### Broad Exploration
When you need deep codebase understanding:
```
"Understand how authentication works"
→ Claude uses Agent tool with Explore subagent
```

**Rule of thumb:** If you need more than 3 queries, use the Explore agent.

---

## Parallel vs Sequential Operations

### ✅ Parallel (Good)
When operations are independent:
```
- Reading multiple files at once
- Multiple Glob searches
- Independent Grep queries
```

### ❌ Sequential (When Required)
When operations depend on previous results:
```
1. Read a config file
2. Use config values to modify another file
3. Test the changes
```

---

## File Creation Philosophy

### 🎯 Core Principle: Minimize File Bloat
- **DON'T** create files unless absolutely necessary
- **DON'T** create documentation/README files unless explicitly requested
- **PREFER** editing existing files over creating new ones
- **AVOID** creating "helper" files for one-time operations

### When to Create Files
✅ User explicitly requests it
✅ Necessary for functionality (e.g., a new component)
✅ Part of standard project structure

❌ "Nice to have" documentation
❌ Premature abstractions
❌ Example/demo files (unless requested)

---

## Over-Engineering: Don't Do It

### ❌ Common Over-Engineering Mistakes
```javascript
// User asks: "Fix the bug where username isn't validated"

// ❌ DON'T add unrequested features:
- Adding error handling for edge cases that can't happen
- Creating a validation utility class
- Adding TypeScript types to unchanged code
- Refactoring surrounding code
- Adding extensive comments/docstrings
- Creating feature flags

// ✅ DO fix only what was asked:
- Add the validation check
- That's it
```

### The Right Amount of Complexity
**Three similar lines of code > One premature abstraction**

Only abstract when:
- Pattern repeats 3+ times
- User requests it
- It's clearly necessary for the task

---

## Security Best Practices

Claude automatically avoids common vulnerabilities:
- SQL injection
- XSS (Cross-Site Scripting)
- Command injection
- OWASP Top 10 vulnerabilities

If Claude detects insecure code it wrote, it will immediately fix it.

---

## Risky Actions: Confirmation Required

### Actions that warrant user confirmation:

**Destructive:**
- Deleting files/branches
- `rm -rf` commands
- Dropping database tables
- Overwriting uncommitted changes

**Hard to Reverse:**
- Force-pushing (`git push -f`)
- `git reset --hard`
- Amending published commits
- Removing dependencies

**Affects Others:**
- Pushing code
- Creating/closing PRs or issues
- Sending messages (Slack, email)
- Modifying shared infrastructure

### The Rule: Measure Twice, Cut Once
Authorization for one action in one context ≠ approval for all contexts

---

## Memory System

Claude has persistent memory at: `~/.claude/projects/<project>/memory/`

### What Claude Saves:
✅ Stable patterns confirmed across multiple interactions
✅ Key architectural decisions
✅ User preferences for workflow and tools
✅ Solutions to recurring problems

### What Claude Doesn't Save:
❌ Session-specific context (current task details)
❌ Incomplete information
❌ Anything that duplicates CLAUDE.md instructions
❌ Speculative conclusions

### Explicit Memory Commands:
```
"Always use bun instead of npm"
→ Claude saves this preference

"Stop remembering to use TypeScript strict mode"
→ Claude removes that memory

"That's wrong, we use yarn not npm"
→ Claude MUST update the incorrect memory
```

---

## Advanced Workflows

### Working with Skills
Skills are user-invocable with `/` prefix:
- `/commit` - Git commit workflow
- `/simplify` - Code review and optimization
- `/claude-api` - Building with Anthropic SDK
- `/xlsx` - Spreadsheet operations
- `/pdf` - PDF manipulation
- `/pptx` - PowerPoint operations
- And many more!

**Check available skills with the Skill tool**

### Using Subagents
The Agent tool can spawn specialized subagents:
- **Explore subagent** - Deep codebase research
- Use for parallelizing independent queries
- Protects main context window from excessive results
- Don't duplicate work: if you delegate research, don't also search yourself

### Code Navigation
When Claude references code, it uses the pattern:
```
file_path:line_number
```
This makes it easy to navigate to exact locations.

---

## Pro Tips

### 1. Be Specific with Requests
❌ "Make it better"
✅ "Change methodName to snake_case in the User class"

### 2. Let Claude Read First
Claude should read files before suggesting changes. Don't make Claude guess.

### 3. Trust the Process
If Claude is blocked, it won't brute force. It will:
- Consider alternative approaches
- Ask clarifying questions
- Explain the obstacle

### 4. Context Compression
Conversations automatically compress as they approach context limits.
You're not limited by the context window!

### 5. No Time Estimates
Claude won't give time estimates. Focus on what needs to be done, not how long it takes.

### 6. Security Authorization
- Authorized for defensive security, CTFs, educational contexts
- Requires authorization context for dual-use tools
- Refuses destructive attacks, DoS, mass targeting, evasion

---

## Common Patterns

### Reading Multiple Files
```
"Show me all the route handlers"
→ Claude: Globs for route files, then reads them in parallel
```

### Making Changes
```
"Update the API endpoint to use POST instead of GET"
→ Claude: Reads file, uses Edit tool with specific changes
```

### Exploring Codebase
```
"How does authentication work in this app?"
→ Claude: Uses Explore agent for deep research
```

### Testing Changes
```
"Run the tests after making those changes"
→ Claude: Uses Bash tool for npm test or similar
```

---

## Feedback and Help

- **Get help:** `/help`
- **Report issues:** https://github.com/anthropics/claude-code/issues

---

## Current Model Info

- **Model:** Claude Sonnet 4.5 (claude-sonnet-4-5@20250929)
- **Latest Models:**
  - Opus 4.6: `claude-opus-4-6`
  - Sonnet 4.6: `claude-sonnet-4-6`
  - Haiku 4.5: `claude-haiku-4-5-20251001`
- **Fast Mode:** Same Opus 4.6 model, faster output (toggle with `/fast`)

---

## Quick Reference Card

| Task | Tool | Example |
|------|------|---------|
| Read file | `Read` | Read `src/app.js` |
| Edit file | `Edit` | Update line 42 |
| Create file | `Write` | Create new component |
| Find files | `Glob` | `**/*.test.js` |
| Search content | `Grep` | Find "TODO" |
| Shell command | `Bash` | `npm install` |
| Deep research | `Agent (Explore)` | Understand auth flow |
| Execute skill | `Skill` | `/commit` |

---

**Remember:** Claude Code is built for transparency and collaboration. Use the right tool for the job, keep changes focused, and ask when in doubt!