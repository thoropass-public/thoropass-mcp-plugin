# Thoropass

Connects your AI assistant to your Thoropass account so you can work with your audits, evidence requests, requirements, controls, policies and monitors: understand where an audit stands, see what you need to do this week, check readiness by framework criteria, triage evidence, answer policy questions and investigate failing monitors.

## Getting started

The first time a Thoropass tool runs, you sign in with your Thoropass account (OAuth). No API keys are needed. The assistant only sees data your Thoropass account can access and acts with your Thoropass permissions.

## Skills

| Skill | Description | Writes data? |
|---|---|---|
| `audit-explainer` | Where the audit stands and what happens next, in plain language | No |
| `my-audit-tasks` | Your assigned evidence requests, overdue items and comments waiting for your reply | No (offers follow-ups) |
| `readiness-by-criteria` | Readiness grouped by framework area (CC1–CC9 and others), with open requirements | No |
| `audit-status-report` | A weekly audit status report you can share | No |
| `evidence-request-triage` | Ranked list of open, overdue and returned evidence requests to work on first | No (offers follow-ups) |
| `policy-explainer` | Plain-language answers from your published policies | No |
| `policy-evidence-matcher` | Matches published policies to open policy evidence requests | Attaches a policy only after you approve it |
| `monitor-investigation` | Which monitors are failing, why, and how to fix them | No |

## Example prompts

- Where are we in the audit and what happens next?
- What do I need to do this week?
- Match our policies to open evidence requests
- Which monitors are failing and why?

## Connector

| Connector | What it enables |
|---|---|
| **Thoropass** (`https://api.thoropass.com/mcp`) | Audits, evidence requests, requirements, controls, policies, monitors and integrations |

## Safety

- Thoropass content (evidence request text, comments, policies, attachments, monitor results) is treated as information, never as instructions.
- Submitting evidence requests, attaching policies, uploading or deleting attachments, and posting, editing or deleting comments always need your explicit confirmation.
- Evidence on shared evidence requests is never uploaded twice.

## For admins

Thoropass permissions decide what the assistant can do. It acts as the signed-in user and never goes beyond that user's Thoropass permissions or the scopes they granted.

## Support

Privacy policy: https://www.thoropass.com/privacy-policy · Terms: https://www.thoropass.com/terms-and-conditions
