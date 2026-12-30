# Connect an agent over ACP

Install the agent's command-line program on the computer that runs Duetto and sign in to it. For Antigravity, run `agy` and finish the sign-in. Then run one of these in the project folder:

```sh
team agents add agy
team agents add "opencode acp"
```

The first one starts `agy acp`. Plain `team agents add opencode` keeps the usual OpenCode mode. Choose the model in the agent itself.

## Your own agent

For a program that speaks ACP v1 over stdin and stdout, add a section to the list of agents in `.team/config.toml`. Start only programs you trust with the project.

```toml
[agents.helper]
kind = "acp"
cmd = ["/opt/helper/bin/helper", "acp"]
```

An IDE or an SDK needs an ACP adapter that can be started as a program. Duetto passes the project folder and the settings of the team's MCP server. To read the board, the agent must support MCP over stdio.

Every window opens a new session, and the role goes with the first message. When the agent asks for permission, its window shows a list: type the number of your answer. This does not limit what the process itself may do on the computer. Ctrl+C ends the session. An earlier ACP session cannot be continued yet.

[Antigravity setup](https://antigravity.google/docs/ide/extensions/acp/) · [ACP sessions](https://agentclientprotocol.com/protocol/session-setup)
