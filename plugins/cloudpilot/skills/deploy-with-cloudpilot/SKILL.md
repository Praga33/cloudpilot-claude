---
name: deploy-with-cloudpilot
description: Deploy, redeploy, check, or debug a web app or API on the user's own Google Cloud (Cloud Run) using CloudPilot. Use when the user asks to deploy, host, publish, ship or put an app online, asks for its live URL, or asks why the deployed app is failing.
---

# Deploying with CloudPilot

CloudPilot is a desktop app that deploys a project folder to the user's own Google Cloud (Cloud Run). Its MCP tools are `deploy`, `deployment_status`, `logs` and `open_cloudpilot`.

## Deploy

1. Make sure the app listens on `0.0.0.0` and reads the port from the `PORT` environment variable. Cloud Run cannot reach a server bound to `127.0.0.1` or `localhost`.
2. Call `deploy` with the absolute path of the project root.
3. If the result says `waitingFor: "approval"`, tell the user to review and approve the plan and monthly cost in the CloudPilot window. If it says `cloud_connection` or `sign_in`, tell them to finish that in CloudPilot, then call `deploy` again.
4. Call `deployment_status` with `wait_seconds: 55` until `status` is `live` or `failed`. Report progress briefly; do not poll faster.
5. When it is live, give the user the URL.

## When it fails

- Read `error.message`, `error.nextAction` and `error.details`.
- For build or runtime problems, call `logs`, fix the code, commit, and call `deploy` again.
- For account, billing or permission problems, explain what the user must do in CloudPilot or Google Cloud. Do not try to work around them.

## Rules

- Never ask for API keys, passwords or other secrets in the chat. CloudPilot asks for them in its own window.
- Every deployment needs the user's approval in CloudPilot. Do not describe a deployment as done until `deployment_status` says `live`.
- After you commit, push or merge changes in a project CloudPilot deploys, ask the user (with a multiple-choice question) whether to deploy now. Deploy only if they agree.
- If the CloudPilot tools are missing, tell the user to install CloudPilot from https://cloud-pilot.net, open it once, and restart Claude Code.
