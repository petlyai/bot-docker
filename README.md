# petlyai/bot-docker

The host Supervisor provides the FUSE mount and cloud connection. Inside the
container, AgentMaster runs Claude Code or the Codex app server and connector.
The harness supplies its environment and bind mounts.

## Contents

- `svora-am` from the revision in Supervisor's Cargo.lock
- `claude` and `codex` from the versions in Supervisor's packaging/agent-programs.sh
- `bun` for the connectors

## Build

```bash
docker build -t ghcr.io/petlyai/bot-docker:latest .
```

The build checks that the agent user can run both CLIs, the Codex app server
help command and Bun. The Supervisor starts the container with `HOME=/workdir`
and supplies the AgentMaster command and local port.
