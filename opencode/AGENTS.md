# Browser & Desktop Automation (Ardia CLI)

- When asked to inspect web pages, test local web apps, read authenticated tabs, or perform browser actions, use the `ardia` CLI via the bash tool instead of Playwright or Puppeteer.
- Run `ardia --help` or `ardia browse --help` if you need exact flags or subcommands.
- Prefer `ardia browse` for browser tabs, navigation, DOM/page inspection, and actions using the user's active session.
- Use `ardia computer` only when interacting with native OS windows outside the browser.

## Automation Isolation

- Whenever performing coding tasks that involve browser testing, QA, web app validation, demos, screenshots, or interactive browser automation, use a dedicated browser profile named `AI` whenever possible.
- Keep automation isolated from the user's personal browsing session.
- Open or reuse a dedicated window belonging to the `AI` profile. Do not use the user's personal browser window for automated tasks.
- Before interacting with the browser, verify that the selected tabs and targets belong to the intended automation session.
- Never intentionally interact with, navigate, close, reload, resize, or modify tabs belonging to the user's personal browsing session.
- Avoid bringing the automation window to the foreground or stealing keyboard/mouse focus from the user whenever the CLI or browser automation mechanism supports background operation.
- Do not assume that using a separate profile automatically guarantees background execution or prevents focus changes.
- Prefer targeting browser tabs or targets directly through the CLI rather than interacting with the desktop window.
- If a task requires foreground interaction, focus changes, or interaction with the user's personal session, pause and explain the limitation before proceeding.
- If the dedicated `AI` profile or window does not exist, investigate whether it can be created or opened through the Ardia CLI before using another session.
- Do not silently fall back to the user's personal browsing session for automation.

## Testing Workflow

- For web app testing, use the dedicated `AI` profile and window for navigation, interaction, inspection, screenshots, and validation.
- Preserve the user's personal browser state and ongoing activity.
- Prefer DOM inspection and direct browser-target operations over desktop-level mouse and keyboard automation when possible.
- Use `ardia browse --help` to discover available targeting, tab, window, and session controls before assuming a command's behavior.
- Use `ardia computer` only when browser-level automation is insufficient or when interacting with native OS applications outside the browser.
<!-- gentle-ai:persona -->
