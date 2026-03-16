# Beastlife Submission Pack (Simple)

## Final files (clean)
1. docs/solution-overview.md
2. docs/runbook.md
3. workflows/customer-support-workflow.json
4. data/customer_queries_sample.csv
5. scripts/replay-sample-queries.ps1
6. diagrams/automation-architecture.mmd
7. diagrams/scaling-architecture-rabbitmq.mmd

## Simple way to run and show output
1. Start n8n on localhost:5678.
2. Import workflows/customer-support-workflow.json.
3. Add credentials/env vars (OpenAI, Meta, Google Sheets, Notion, Gmail).
4. Activate workflow.
5. Run sample load:
	powershell -ExecutionPolicy Bypass -File scripts/replay-sample-queries.ps1
6. Show output from:
	- n8n Executions
	- Google Sheet Raw_Log tab
	- Notion escalation tickets
	- Looker Studio charts (issue % and trend)

## What to say in demo (short)
1. We use automation-first keyword rules, AI only for unmatched messages.
2. Every message is classified and logged for percentage analytics.
3. Refund/payment/angry cases are escalated automatically.
4. Same logic scales to high volume with RabbitMQ worker queues.
