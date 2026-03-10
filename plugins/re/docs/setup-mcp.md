# MCP Server Setup Guide

The Research Engine works immediately with Claude's built-in WebSearch and WebFetch. These MCP servers are optional enhancements.

## Brave Search MCP (Recommended)

Provides extended web search capabilities with 2,000 free queries per month.

### Setup

1. **Get a free API key** at https://api.search.brave.com/
   - Create an account
   - Subscribe to the Free plan (2,000 queries/month)
   - Copy your API key

2. **Set the environment variable**:

   ```bash
   # Add to your shell profile (~/.zshrc or ~/.bashrc)
   export BRAVE_API_KEY="your-api-key-here"
   ```

3. **Configure in .mcp.json**:

   Copy `.mcp.json.example` to `.mcp.json` and update the `BRAVE_API_KEY` value.

4. **Verify**: Run `/re` and check that Brave Search shows as "Active".

### Usage Notes

- Free tier: 2,000 queries/month (sufficient for ~50 research sessions)
- No credit card required for free tier
- Results are more comprehensive than basic web search for niche queries

## Playwright MCP (Optional)

Provides full browser automation for scraping interactive pages, SPAs, and content behind JavaScript rendering.

### Setup

1. **Install Playwright**:

   ```bash
   npx playwright install chromium
   ```

2. **Configure in .mcp.json**:

   Copy `.mcp.json.example` to `.mcp.json` if not done already. Playwright requires no API key.

3. **Verify**: Run `/re` and check that Playwright shows as "Active".

### Usage Notes

- No API key needed — runs locally
- Useful for pages that require JavaScript to render content
- Heavier than WebFetch — only used when simpler tools fail
- Browser automation runs headless by default

## Troubleshooting

### Brave Search not working

1. Check that `BRAVE_API_KEY` is set: `echo $BRAVE_API_KEY`
2. Verify the key is valid: `curl -H "X-Subscription-Token: $BRAVE_API_KEY" "https://api.search.brave.com/res/v1/web/search?q=test"`
3. Check you haven't exceeded the 2,000 monthly query limit

### Playwright not working

1. Ensure Chromium is installed: `npx playwright install chromium`
2. Check that `npx @playwright/mcp@latest` runs without errors
3. On macOS, you may need to grant terminal access in System Preferences > Privacy & Security

### General MCP Issues

- MCP servers are configured in `.mcp.json` at the project root
- Each server runs as a subprocess and can be restarted by reloading the plugin
- Run `/re` to check server status at any time
