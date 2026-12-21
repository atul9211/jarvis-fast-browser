# Jarvis Fast Browser

Ultra-fast headless browsing for AI agents. A Lightpanda CDP engine paired with the agent-browser CLI, wrapped in one script that auto-starts the browser and keeps a session alive between commands.

Measured on a small Linux VM: page open 0.7-2.9s, accessibility snapshot 0.04-0.24s.

## Usage

```bash
./fast-browser.sh open https://example.com
./fast-browser.sh snapshot -i
./fast-browser.sh click @e1
./fast-browser.sh fill @e2 "text"
./fast-browser.sh read https://example.com
./fast-browser.sh close
```

## Setup

1. Download the Lightpanda binary from https://github.com/lightpanda-io/browser and place it beside the script as `lightpanda`.
2. Install agent-browser: `npm install agent-browser` and point `AB` in the script at its binary.
3. Run the script. It starts Lightpanda on 127.0.0.1:9222 if needed, then forwards your command.

## Limits

Public pages only: no saved logins or cookies, partial Web API coverage, no full-Chrome rendering. Use a real browser for login, payment, OTP and bot-wall steps. The CDP endpoint has no authentication, keep it bound to 127.0.0.1.

## License

MIT
