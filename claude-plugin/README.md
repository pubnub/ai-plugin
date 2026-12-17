# PubNub Realtime Development

Build production-ready chat, multiplayer games, live events, auctions,
delivery tracking, and collaborative apps using natural language. This plugin
packages PubNub AI Skills, guided commands, and the hosted PubNub MCP server
for AI agents.

## What's Included

| Component | Details |
| --- | --- |
| **Hosted MCP server** | The [PubNub MCP server](https://www.pubnub.com/docs/ai-development/mcp-server) for documentation, messaging, presence, history, App Context, Illuminate, Insights, and keyset management |
| **Skills** | Domain-specific guidance covering PubNub platform features |
| **Commands** | Guided workflows for common realtime application types |

## Install

### Claude Code

Add the PubNub marketplace and install the plugin:

```text
/plugin marketplace add pubnub/ai-plugin
/plugin install pubnub-realtime-development@pubnub
```

The skills and commands load when Claude Code starts a new session. Use `/mcp`
to check the PubNub server connection and complete OAuth authentication when
prompted.

### Claude.ai and Cowork

After the plugin is published in Anthropic's directory, add it from
**Customize > Plugins**. Connect the bundled PubNub connector from the
plugin's **Connectors** tab and sign in with your PubNub account.

## Skills

Skills teach AI agents how to design and implement PubNub features. The agent
selects the relevant skill from your request and loads its detailed
instructions and references only when needed. Skills cover pub/sub, chat,
presence, security, App Context, scale, reliability, Functions, history,
Events & Actions, observability, keyset management, and Illuminate.

Use-case skills for multiplayer gaming, live auctions, sports updates, stock
quotes, betting, voting, delivery tracking, and telemedicine are not part of
this plugin. They are available in
[PubNub Skills on GitHub](https://github.com/pubnub/skills).

## Commands

Invoke commands with the plugin-qualified form, such as
`/pubnub-realtime-development:build-chat-app`.

| Command | What it builds |
| --- | --- |
| `scaffold-pubnub-app` | A PubNub application tailored to a language and use case |
| `build-chat-app` | Chat with messaging, presence, history, and user profiles |
| `build-multiplayer-game` | A lobby, state synchronization, matchmaking, and reconnect handling |
| `build-live-auction` | Realtime bidding, anti-sniping, presence, and bid history |
| `build-sports-dashboard` | Live scores, play-by-play, and viewer presence |
| `build-delivery-tracker` | GPS streaming, order status, dispatch, and customer tracking |
| `build-telemedicine-app` | Secure chat, a virtual waiting room, and WebRTC signaling |
| `setup-illuminate` | Realtime analytics, decisions, and automation |

## MCP Connector

The plugin references the hosted [PubNub MCP server](https://www.pubnub.com/docs/ai-development/mcp-server).
The connector uses OAuth to access PubNub resources on your behalf. Do not add
publish, subscribe, secret, or access tokens to the plugin files.

## Data

The static plugin files do not collect or store user data. When you connect
the PubNub MCP server and invoke a tool, the AI agent sends the information
required for that request to `mcp.pubnub.com`. Depending on the tool, this can
include your prompt, PubNub account or keyset identifiers, channel names,
message content, metadata, and tool parameters.

## License

This project is licensed under the terms in [LICENSE](LICENSE).
