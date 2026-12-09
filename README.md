# API Test Studio

**Created by Udit Kumar** · v1.1.0

A local-first API testing and performance analysis utility for developers and QA engineers. Import cURL or configure a request manually, map CSV records to JSON, and inspect individual results and aggregate latency metrics.

## Quick start (Windows)

1. Install Node.js 22 or newer from https://nodejs.org/.
2. Extract the release ZIP and double-click `START.bat`.
3. Open http://127.0.0.1:8787 if the browser does not open automatically.
4. Keep the server window open. Press Ctrl+C in that window to stop it.

Alternatively, run `node server.js` from the extracted directory. No npm install is required.

## Try the built-in demo

Click **Load local demo**, **Prepare requests**, select Sequential mode, confirm authorization and click **Start prepared run**. Four validations should pass, including an intentional expected business error.

## Features

- cURL import and manual HTTP configuration; custom headers and JSON bodies.
- CSV input, automatic/manual field mapping, record selection, repeat count and request preview.
- Sequential, parallel, worker-pool and batch execution with configurable rate, concurrency, timeout and ramp-up.
- Live progress, pause/resume/stop, per-request details and expected HTTP/business error validation.
- Latency statistics including minimum, maximum, mean, P50, P95 and P99; CSV, JSON and HTML exports.
- TLS verification enabled by default, with an explicit per-run bypass for authorized non-production testing.

See [README.txt](README.txt) for detailed usage and limits and [SECURITY.md](SECURITY.md) for safe operation.

## Current limitations

Node.js is required; no standalone executable. CSV input only (convert Excel to CSV). One run retained in memory, no persistent history, no k6 integration. Maximum 10,000 requests per run, 100 concurrent requests and 100 starts per second; these are software ceilings, not recommended target loads. Redirects are not followed. Response capture is bounded.

## License

No public usage or redistribution license has been selected yet. Contact the repository owner for permission. Publication and licensing are subject to applicable employer and intellectual-property policies.
