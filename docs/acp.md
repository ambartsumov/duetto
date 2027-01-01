# Connect an agent over ACP

[Русская версия](acp.ru.md)

In the app, open **More → Team settings → Add an agent**. Pick an agent; if it is not on the computer yet, confirm the installation. Agents that are already there come first.

The same from the project folder:

```sh
team agents add gemini            # an agent from the catalog that is on this computer
team agents add gemini --install  # the same, installed first
team agents add opencode
team agents add agy
```

`team agents --json` lists the whole catalog. It is a snapshot of the [ACP registry](https://github.com/agentclientprotocol/registry) that comes with each release of Duetto. Nothing is installed without `--install` or your answer. A download with a checksum is used only if the checksum matches. An agent that cannot be installed this way has a link to its site.

One agent is enough for a team, and any agent can be the lead. OpenCode has free models that need no account: `team agents add opencode`, or `team agents add "opencode acp"` to use it over ACP. Some free models may use what you send to improve themselves: check [their terms](https://opencode.ai/docs/console/models/) before you give them private code.

If the agent has no account yet, its window lists the ways to sign in. Type the number, or sign in with the agent's own command and press Enter. Choose the model in the agent itself.

## Your own agent

A program that speaks ACP v1 over stdin and stdout is added by its command. The last word has to be `acp`, `--acp` or `--experimental-acp`:

```sh
team agents add "my-agent acp"
```

Any other command goes into `.team/config.toml`. Start only programs you trust with the project.

```toml
[agents.helper]
kind = "acp"
cmd = ["/opt/helper/bin/helper", "serve"]
```

An IDE or an SDK needs an ACP adapter that can be started as a program. Duetto passes the project folder and the settings of the team's MCP server. To read the board, the agent must support MCP over stdio.

## Sessions and permissions

If the agent can resume a conversation, Duetto tries to reopen its saved session on the next launch. If the agent rejects the request or there is no saved session, Duetto starts a new one. The role goes with the first message after launch.

To answer a permission request, enter the option number in the agent window. Without an interactive terminal, Duetto cancels the request. This does not restrict the process's own permissions on the computer.

During a reply, Ctrl+C asks the agent to cancel the current turn. At the `>` prompt, Ctrl+C closes the ACP client.

[Antigravity setup](https://antigravity.google/docs/ide/extensions/acp/) · [ACP sessions](https://agentclientprotocol.com/protocol/session-setup)
