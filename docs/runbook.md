# Run and Generate Output

## 1) Start n8n (easy)
Use Docker (recommended).

Run this command:

docker run -it --rm ^
  --name n8n ^
  -p 5678:5678 ^
  -e N8N_HOST=localhost ^
  -e N8N_PORT=5678 ^
  -e N8N_PROTOCOL=http ^
  -e NODE_FUNCTION_ALLOW_BUILTIN=crypto ^
  -e OPENAI_API_KEY=your_openai_key ^
  -e META_WHATSAPP_TOKEN=your_meta_token ^
  -e WHATSAPP_PHONE_NUMBER_ID=your_phone_number_id ^
  -e META_INSTAGRAM_TOKEN=your_instagram_token ^
  -e IG_BUSINESS_ID=your_ig_business_id ^
  -e SUPPORT_STAFF_PHONE=919999999999 ^
  -e GSHEET_ID=your_google_sheet_id ^
  -e NOTION_DB_ID=your_notion_db_id ^
  n8nio/n8n

Open n8n at http://localhost:5678

## 2) Import Workflow
- Open workflow editor
- Import file: workflows/customer-support-workflow.json
- Connect credentials for Gmail, Notion, Google Sheets
- Activate workflow

## 3) Create Google Sheet Output Table
Create sheet tab named Raw_Log with headers:
Timestamp | Platform | SenderID | Message | Category | Sentiment | Method | Resolved | ResponseTime | WeekNumber | Month

## 4) Send One Test Message Manually
PowerShell command:

Invoke-RestMethod -Method Post -Uri "http://localhost:5678/webhook/beastlife-support-inbound" -ContentType "application/json" -Body '{"platform":"whatsapp","sender_id":"919000000001","message_text":"where is my order BL1234","timestamp":"2026-03-16T10:30:00Z"}'

Expected behavior:
- category: Order Status
- method: Auto
- row appended in Raw_Log

## 5) Generate Bulk Output from Sample Dataset
Run from workspace root:

powershell -ExecutionPolicy Bypass -File scripts/replay-sample-queries.ps1

This sends all rows from data/customer_queries_sample.csv.

## 6) Verify Generated Output
Check 3 places:
1. n8n Executions tab
- each POST should show completed execution
2. Google Sheet Raw_Log tab
- rows should appear with category, sentiment, method, resolved
3. Notion database
- escalated cases should create tickets

## 7) Generate Dashboard Output
In Looker Studio, connect Raw_Log and create:
- Pie chart: Category vs Record Count
- Stacked weekly bar: WeekNumber + Category
- KPI cards: Total Queries, Escalation %, Auto %, Avg ResponseTime

## 8) Quick Troubleshooting
- 404 on webhook: ensure workflow is Active and path is exact
- Crypto module error: set NODE_FUNCTION_ALLOW_BUILTIN=crypto
- No rows in sheet: verify Google Sheets credential and GSHEET_ID
- No AI classification: verify OPENAI_API_KEY
- No escalation ticket: verify Notion credential and NOTION_DB_ID

## 9) Expected Category Split from Sample File
From current sample file (55 records):
- Order Status: 16.36%
- Payment Issue: 14.55%
- Product Complaint: 14.55%
- General Query: 14.55%
- Delivery Delay: 14.55%
- Subscription Issue: 12.73%
- Refund Request: 12.73%

## Can we run it here right now?
Yes, if Docker is installed and your API keys are available.

Quick check command:
docker --version

If Docker works, follow steps 1 to 5 and you will generate output immediately.
