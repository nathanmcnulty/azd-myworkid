# Agent guidance

Read [docs/agent-assisted-deployment.md](docs/agent-assisted-deployment.md) before assisting with deployment.

- Follow the guide's separate authority and target checks for writes. Never recommend device-code authentication, print or persist secrets or real azd environment contents, or proceed on an ownership mismatch.

Maintainers can use the shared `azd-maintain` skill from `azd-reference` if installed.
