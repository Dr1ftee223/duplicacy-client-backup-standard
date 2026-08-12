# Licensing decision note

Duplicacy is technically suitable for the RES-501 S3/MinIO backup requirement, but licensing must be accepted before production use.

## Decision

Use this package as a technical candidate and pilot implementation.

Do not mark Duplicacy as the final production standard until the organization accepts the Duplicacy CLI licensing terms for the intended usage.

## Reason

The Duplicacy CLI supports S3-compatible storage, encryption, deduplication, backup, check, prune, and restore workflows. This matches the technical backup requirements well.

The remaining blocker is not technical. It is a licensing/commercial-use decision.

## Practical rule

- Personal/lab testing: acceptable for validation.
- Commercial production: verify and approve Duplicacy CLI license first.
- If a no-license-cost production tool is required, prefer Restic or Kopia instead.

## Sources

- https://github.com/gilbertchen/duplicacy
- https://github.com/gilbertchen/duplicacy/wiki/Storage-Backends
