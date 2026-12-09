# Security and responsible use

- Test only endpoints and load levels you are authorized to test. Start with a single request and increase gradually in approved test environments.
- Keep TLS verification enabled. Prefer company-approved CA certificates. Disabling verification removes server identity checks and exposes credentials and data to interception; never use it in production.
- Keep the server bound to loopback. Do not expose it as a shared network service.
- Use synthetic or approved test data. Never commit real customer records, private URLs, credentials, tokens, certificates, request/response exports or logs.
- Common sensitive headers are redacted in exports, but request/response bodies may still contain confidential data. Inspect every export before sharing.
- Report security concerns privately to the repository owner. Do not include confidential payloads in public issues.

This initial release has not undergone an independent security audit or large-scale benchmarking.
