# md2gdoc

Convert Markdown files to Google Docs with proper formatting.

Headings, bold text, bullet lists, and nested structure are preserved. No manual cleanup needed.

## How it works

1. Pre-processes markdown to fix block boundaries pandoc would otherwise merge
2. Runs a Lua filter to promote bold-only lines to headings
3. Converts to HTML via pandoc
4. Uploads HTML to Google Drive, then copies as a Google Doc (triggers Drive's format conversion)
5. Cleans up intermediate files

## Requirements

- [pandoc](https://pandoc.org/installing.html)
- [gws](https://github.com/EliasSchlie/gws) (Google Workspace CLI, authenticated)
- Python 3

## Install

```bash
git clone https://github.com/EliasSchlie/md2gdoc.git
cd md2gdoc
# Add to PATH or symlink
ln -s "$(pwd)/md2gdoc" /usr/local/bin/md2gdoc
```

## Usage

```bash
md2gdoc document.md
# https://docs.google.com/document/d/.../edit

md2gdoc document.md --name "My Document"
md2gdoc document.md --parent FOLDER_ID
```

### Options

| Flag | Description |
|------|-------------|
| `--name NAME` | Document title (default: filename without extension) |
| `--parent ID` | Google Drive folder ID to place the doc in |
| `--keep-html` | Keep the intermediate HTML file |
| `--no-cleanup` | Don't delete intermediate Drive files |

## What gets converted

| Markdown | Google Docs |
|----------|-------------|
| `## Heading` | Heading 2 |
| `### Heading` | Heading 3 |
| `**Bold-only line**` | Heading 3 |
| `- item` | Bullet list |
| `**label**: text` in a list | Bold label in bullet |
| Regular paragraphs | Normal text |
| YAML frontmatter | Stripped |

## Limitations

- Tables are not converted (pandoc HTML tables don't map to Google Docs tables via Drive conversion)
- Images/embeds are not supported
- Nested lists may not preserve all indent levels
