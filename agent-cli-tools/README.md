# Agent CLI Tools (Windows)

Fast, `.gitignore`-aware CLI tools that give coding agents clean plain-text and structured output with minimal token overhead, replacing slower PowerShell and cmd defaults (`Select-String`, `Get-ChildItem -Recurse`, `ConvertFrom-Json`, `findstr`, `dir /s`).

---

## Included Packages

| Command | Replaces | Purpose | Winget ID |
| :--- | :--- | :--- | :--- |
| **`rg`** | `Select-String` / `findstr` | Fast text and regex search that respects `.gitignore` | `BurntSushi.ripgrep.MSVC` |
| **`fd`** | `Get-ChildItem -Recurse` / `dir /s` | Fast file and directory discovery that respects `.gitignore` | `sharkdp.fd` |
| **`jq`** | `ConvertFrom-Json` | Slice, filter, and transform JSON in the terminal | `jqlang.jq` |
| **`yq`** | Manual YAML/TOML parsing | Query and edit YAML, TOML, and XML files | `MikeFarah.yq` |
| **`sg`** (`ast-grep`) | Fragile regex code searches | Structural AST-based code search and refactoring | `ast-grep.ast-grep` |

---

## Quick Install

Run the included PowerShell script:

```powershell
.\install-cli-tools.ps1
```

Or run the `winget` one-liner directly:

```powershell
winget install BurntSushi.ripgrep.MSVC sharkdp.fd jqlang.jq MikeFarah.yq ast-grep.ast-grep
```

Restart your terminal after installation so `PATH` picks up the new binaries.

---

## Agent Rule

Pair these tools with the matching rule in [`../AGENTS/AGENTS.md`](../AGENTS/AGENTS.md) so agents reach for them by default:

```markdown
- Use installed modern CLI tools directly instead of PowerShell/cmd equivalents (`Select-String`, `Get-ChildItem -Recurse`, `ConvertFrom-Json`, `findstr`, `dir /s`): `rg` for text/regex search, `fd` for finding files, `jq` for JSON, `yq` for YAML/TOML/XML, and `sg` (`ast-grep`) for structural AST code search and refactoring.
```

---

## Verification

Open a fresh terminal and verify each binary is on `PATH`:

```powershell
rg --version
fd --version
jq --version
yq --version
sg --version
```
