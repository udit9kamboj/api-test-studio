API TEST STUDIO 1.1 — Created by Udit Kumar — Windows quick start
========================================
Requires Node.js 22 or newer. No npm install, external packages, cloud or paid services.
Extract the entire ZIP. Double-click START.bat. Keep the server window open.
Or open PowerShell in this folder and run: node server.js
Browse http://127.0.0.1:8787

FIRST TEST (NO COMPANY API)
1. Click Load local demo.
2. Click Prepare requests (4 requests).
3. Select Sequential, tick authorization, click Start prepared run.
4. Expect 4 successful validations; the INVALID row intentionally returns ERR-R400.
5. View individual results; export CSV/JSON/HTML.

YOUR API
Import Postman cURL (Bash format) or enter URL, method, headers and JSON manually.
Remove // comments from JSON. cURL is parsed, not executed. Redirects are not followed.
Upload UTF-8 comma-separated CSV. Header names matching JSON leaf names or full paths
are mapped automatically. Check mapping, select first N/all/last/random/range, repeat,
prepare requests and inspect preview. CSV strings preserve leading zeros; numbers and
booleans follow sample types. ExpectedHTTPStatus and ExpectedErrorCode are optional.
If no expected error is specified, nonempty root or body ErrorCode counts as failure.
Single request uses first selected input. Bulk uses prepared inputs. Select mode and
approved limits, confirm authorization. Start low (e.g. 5 requests, concurrency 1).
Parallel requires all requests to fit concurrency limit; rate cap still spaces starts.
Hybrid maintains a bounded worker pool; batch waits for each wave to finish.
Pause stops new scheduling, not active requests. Stop attempts to abort active client
requests; server-side work may continue. No automatic retry for safety.

LIMITS / SECURITY
Only one run retained in RAM; starting another replaces previous run. Export first.
10,000 requests/run, concurrency <=100, starts/sec <=100, timeout <=300 seconds.
Response capture capped at 2 MB per response and 64 MB per run. Large results may
make live polling slower; use smaller batches. No persistent database or k6 yet.
HTTP redirects not followed. TLS verification ON by default. For approved non-production
HTTPS testing only, uncheck SSL certificate verification in API configuration and confirm
the warning when starting a run. This bypass is scoped to that run, not Node globally.
OFF disables server identity checks: credentials/data may be intercepted. Never use
OFF in production. Prefer an approved CA for secure operation. The tool cannot reliably
identify production endpoints, so this restriction relies on operator authorization.
Importing cURL -k/--insecure prompts for confirmation. Each new import defaults to ON.
START.bat uses system CAs when supported by Node. VPN/network access may be needed.
Loopback-only server; do not expose to the network. Credentials are kept in memory,
common sensitive headers are redacted in exports, but bodies may contain sensitive data.
Use approved DEV/UAT targets and approved test data; don't load-test without permission.
HTML report is summary only; JSON export includes individual bodies. CSV summary
protects against common spreadsheet formula injection. CSV input only (save Excel as CSV).
Stop server with Ctrl+C. If port 8787 is already in use, close the previous instance.
