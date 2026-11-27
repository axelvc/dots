# Browser & Desktop Automation (Ardia CLI)
- When asked to inspect web pages, test local web apps, read authenticated tabs, or perform browser actions, use the `ardia` CLI via the bash tool instead of Playwright or Puppeteer.
- Run `ardia --help` or `ardia browse --help` if you need exact flags or subcommands.
- Prefer `ardia browse` for browser tabs, navigation, DOM/page inspection, and actions using the user's active session.
- Use `ardia computer` only when interacting with native OS windows outside the browser.

