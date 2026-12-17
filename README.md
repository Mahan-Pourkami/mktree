# mktree

A lightweight Bash CLI that turns ASCII directory trees into real folders and files. Automatically strips inline `# comments` and works with both files and piped `stdin`.

## Installation

### Quick Install (User-only, no `sudo`)

```bash
curl -fsSL [https://raw.githubusercontent.com/Mahan-Pourkami/mktree/main/install.sh](https://raw.githubusercontent.com/Mahan-Pourkami/mktree/main/install.sh) | bash
```

### Manual Install

```bash
git clone [https://github.com/Mahan-Pourkami/mktree.git](https://github.com/Mahan-Pourkami/mktree.git)
cd mktree
chmod +x bin/mktree
cp bin/mktree ~/.local/bin/mktree
```

## Usage

### From a file

```bash
mktree examples/sample-tree.txt
```

### From `stdin` (paste directly in terminal)

```bash
mktree << 'EOF'
my-project/
├── src/
│   ├── index.ts     # Entry point
│   └── utils.ts
└── package.json
EOF
```

### Options

| Flag | Description |
| :--- | :--- |
| `-d`, `--dry-run` | Preview paths without creating any files or directories |
| `-q`, `--quiet` | Suppress output messages |
| `-h`, `--help` | Show help message and exit |

## License

MIT
