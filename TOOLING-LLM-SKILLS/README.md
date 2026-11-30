# Tooling & Document Engineering LLM Skills (`TOOLING-LLM-SKILLS`)

> Dedicated collection of document generation, OOXML schema validation, format manipulation, and API integration skills for AI coding assistants (**Cursor IDE**, **Claude Code**, and **Google Antigravity**).

Extracted from the platform core to maintain lean, domain-isolated repositories without mixing heavy document validation schemas and SDK utilities into web or native codebases.

---

## Repository Structure

```text
TOOLING-LLM-SKILLS/
├── README.md               # Master catalog & usage guide
├── LICENSE                 # MIT License with Apache-2.0 third-party notices
├── shared/                 # Shared validation runtime & schemas
│   └── office/             # Deduplicated OOXML validator engine & ISO-IEC schemas
└── skills/                 # Standalone tooling skills
    ├── docx/               # Word document (.docx) generation, editing & redlining
    ├── pptx/               # PowerPoint (.pptx) creation, slide layouts & validation
    ├── xlsx/               # Excel (.xlsx) financial modeling, formulas & recalc
    ├── pdf/                # PDF form filling, table extraction & coordinate mapping
    ├── claude-api/         # Anthropic Claude SDK patterns, caching & migrations
    ├── mcp-builder/        # MCP server design & implementation (FastMCP / TypeScript SDK)
    ├── skill-creator/      # Authoring, evaluating, and optimizing agent skills
    ├── figma-mcp-design-system/ # Figma MCP canvas tokens, auto-layout & component matrices
    └── jira-issue-workflow/     # Jira ticket analysis, commenting & status transitions
```

---

## Skills Catalog

| Skill | Type | Description |
| :--- | :--- | :--- |
| **[docx](skills/docx/SKILL.md)** | `[User Workflow]` | Word document creation, OOXML manipulation, tracked changes, comments, and XSD validation. |
| **[pptx](skills/pptx/SKILL.md)** | `[User Workflow]` | PowerPoint slide deck creation, custom layouts, shape geometry, and presentation XML validation. |
| **[xlsx](skills/xlsx/SKILL.md)** | `[User Workflow]` | Excel spreadsheet modeling, dynamic formulas, LibreOffice recalculation, and format conversions. |
| **[pdf](skills/pdf/SKILL.md)** | `[User Workflow]` | PDF text/table extraction, form inspection, fillable annotations, and visual coordinate bounding. |
| **[claude-api](skills/claude-api/SKILL.md)** | `[User Workflow]` | Anthropic Claude SDK usage: model IDs, adaptive thinking, streaming, tool input streaming, and migrations. |
| **[mcp-builder](skills/mcp-builder/SKILL.md)** | `[User Workflow]` | Creating high-quality MCP servers for external API/service integration in Python (FastMCP) or Node/TypeScript (MCP SDK). |
| **[skill-creator](skills/skill-creator/SKILL.md)** | `[User Workflow]` | Creating new skills, editing/optimizing existing skills, running evals, and tuning description trigger accuracy. |
| **[figma-mcp-design-system](skills/figma-mcp-design-system/SKILL.md)** | `[User Workflow]` | Design inside Figma via Figma MCP: two-layer color tokens, auto-layout variables, and 25-variant state matrices. |
| **[jira-issue-workflow](skills/jira-issue-workflow/SKILL.md)** | `[User Workflow]` | Retrieve Jira tickets, extract acceptance criteria, post comments, and transition statuses via MCP or REST API. |

---

## Shared Office Validator Architecture

The `docx`, `pptx`, and `xlsx` skills share a single, deduplicated validator engine located in `shared/office/`. This consolidates the 11 OpenXML Python validator files (`validate.py`, `soffice.py`, `validators/`, `helpers/`) and standard ISO-IEC 29500-4 schemas, eliminating duplicate script overhead.

Each skill directory (`skills/docx/scripts/office`, `skills/pptx/scripts/office`, `skills/xlsx/scripts/office`) links directly to `shared/office/`, allowing commands to be run either from the shared root or per-skill:

```bash
# Validate directly via shared engine
python shared/office/validate.py presentation.pptx

# Or validate via skill path
python skills/docx/scripts/office/validate.py document.docx --original template.docx
```

---

## How to Use Across AI Tools

### Cursor IDE
Reference any skill directly in Chat or Composer:
```text
@TOOLING-LLM-SKILLS/skills/docx/SKILL.md
@TOOLING-LLM-SKILLS/skills/claude-api/SKILL.md
```

### Claude Code & Google Antigravity
Reference the skill by path or configure the repository within your agent's skills search path.

---

## License

This repository is licensed under the [MIT License](LICENSE).
Individual skills derived from Anthropic's official skills repository retain their original [Apache-2.0](skills/docx/LICENSE.txt) licenses.
