# CloudPilot for Claude Code

Deploy the apps you build with Claude Code to **your own Google Cloud** with [CloudPilot](https://cloud-pilot.net). Ask Claude to "deploy this app", approve the plan and cost in CloudPilot, and get a live HTTPS URL.

## Install

1. Install the [CloudPilot desktop app](https://cloud-pilot.net) (macOS) and open it once.
2. In Claude Code:

```
/plugin marketplace add Praga33/cloudpilot-claude
/plugin install cloudpilot@cloudpilot
```

3. Start a new Claude Code session in your project.

## What you get

- **Deploy from the chat:** "Deploy this app with CloudPilot", or `/cloudpilot:deploy`.
- **Deploy after commits:** after Claude commits, pushes or merges in a project CloudPilot deploys, it asks whether to deploy the new commits.
- **Fix failures:** Claude reads the deployment error and the Cloud Run logs, fixes the code and deploys again.

Every deployment is approved by you in the CloudPilot window. Google Cloud credentials stay in your system keychain; this plugin contains none.

## Requirements

- macOS with CloudPilot 0.1.14 or later.
- Windows: use **Settings → AI coding tools → Connect** in CloudPilot instead of this plugin for now.

## License

MIT
