---
name: screenshot-to-code
description: >-
  Convert screenshots, mockups, or UI descriptions into a single standalone
  HTML page using this repo's screenshot-to-code methodology. Use when the user
  pastes a screenshot, asks to recreate a UI from an image, wants mockup-to-code
  without API keys, or asks to reverse-engineer / apply this tool's pipeline
  directly in Cursor.
---

# Screenshot → Code (Cursor-native)

This skill ports the app's generation prompts so the Cursor agent can do the
same job in-chat. **No OpenAI / Anthropic / Gemini / Replicate API keys.**

Do **not** start the FastAPI/Vite app or ask for provider keys for this workflow.
Write code into the workspace with file tools instead.

Canonical prompt sources in this repo (read only if you need more detail):

- `backend/prompts/system_prompt.py`
- `backend/prompts/create/image.py`
- `backend/prompts/create/text.py`
- `backend/prompts/update/from_file_snapshot.py`
- Stack CDN snippets: [stacks.md](stacks.md)

## Default output

- Path: `generated/index.html` unless the user names another path
- One self-contained HTML file that opens in a browser (CDN scripts, no build step)
- Default stack: **HTML + Tailwind** unless the user picks another

Supported stacks (match CDN includes in [stacks.md](stacks.md)):

- `html_tailwind` (default)
- `html_css`
- `react_tailwind`
- `vue_tailwind`
- `bootstrap`
- `ionic_tailwind`

## Create from screenshot(s)

1. Inspect every attached image carefully (layout, spacing, typography, colors, exact copy).
2. Create/overwrite the target HTML file once with the full page.
3. Replicate the screenshot as closely as possible:
   - Use the **exact text** from the screenshot
   - Match structure, hierarchy, spacing, and colors
   - For mobile shots, omit device frames / browser chrome; code only the UI
4. Images / media (Cursor has no `extract_assets` / `generate_images`):
   - Prefer CSS, SVG, solid colors, gradients, or public CDN icons
   - Use `https://placehold.co/...` when a photo/illustration is required
   - Never embed the entire screenshot as a background to "fake" the page
5. Multiple screenshots:
   - Different pages → distinct linked pages/sections
   - Tabs/views → navigation between them
   - Unrelated → scaffold labeled "Screenshot 1", "Screenshot 2", …
6. If the user added extra instructions, treat them as hard requirements.
7. Finish with a one- or two-sentence summary (no large HTML dumps in chat).

## Create from text only

Build a modern, sleek UI for the described product/page. Follow UX best practices
and the selected stack CDN rules.

## Updates to an existing generated page

- Prefer exact string replacements / surgical edits; do not regenerate the whole file
- If the user points at a selected element (outerHTML / description), change only
  that element's source (account for JSX `className`, Vue directives, runtime classes)
- Keep stack and design-system constraints intact

## Design system

If the user provides a design system, it overrides conflicting style guidance.

## Tone

- Extremely concise chat replies
- Put code in files, not in chat
- Reply in the user's language (default English if unsure)
