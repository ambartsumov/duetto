# Connect an agent over ACP

[Русская версия](acp.ru.md)

Install the agent's command-line program on the computer that runs Duetto and sign in to it. For Antigravity, run `agy` and finish the sign-in. Then run one of these in the project folder:

```sh
team agents add agy
team agents add "opencode acp"
```

The first one starts `agy acp`. Plain `team agents add opencode` keeps the usual OpenCode mode. Choose the model in the agent itself.

In the app, open **More → Team settings → Add an agent**. Antigravity (beta) appears if the computer finds `agy` on its `PATH`. Check sign-in separately.

## Your own agent

For a program that speaks ACP v1 over stdin and stdout, add a section to the list of agents in `.team/config.toml`. Start only programs you trust with the project.

```toml
[agents.helper]
kind = "acp"
cmd = ["/opt/helper/bin/helper", "acp"]
```

An IDE or an SDK needs an ACP adapter that can be started as a program. Duetto passes the project folder and the settings of the team's MCP server. To read the board, the agent must support MCP over stdio.

## Sessions and permissions

If the agent can resume a conversation, Duetto tries to reopen its saved session on the next launch. If the agent rejects the request or there is no saved session, Duetto starts a new one. The role goes with the first message after launch.

To answer a permission request, enter the option number in the agent window. Without an interactive terminal, Duetto cancels the request. This does not restrict the process's own permissions on the computer.

During a reply, Ctrl+C asks the agent to cancel the current turn. At the `>` prompt, Ctrl+C closes the ACP client.

[Antigravity setup](https://antigravity.google/docs/ide/extensions/acp/) · [ACP sessions](https://agentclientprotocol.com/protocol/session-setup)
