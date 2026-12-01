# Napkin Runbook

## Curation Rules
- Re-prioritize on every read.
- Keep recurring, high-value notes only.
- Max 10 items per category.
- Each item includes date + "Do instead".

## Execution & Validation (Highest Priority)
1. **[2026-12-01] `docs/` holds compiled Flutter web output (`main.dart.js` ~4.3 MB)**
   Do instead: exclude `docs/` when running AST/code-graph extraction (`graphify`) or bulk source searches.

## Shell & Command Reliability
1. **[2026-12-01] `rg` (ripgrep) is not on PATH in PowerShell**
   Do instead: use `Select-String` (e.g. `Get-ChildItem -Recurse -Filter *.dart lib | Select-String -Pattern ...`).

## Domain Behavior Guardrails
1. **[2026-12-01] `FirebaseAuth.currentUser` uses pseudo-email (`<id>@wpsayim.local`) without `displayName`**
   Do instead: read `users/{uid}.fullName` from Firestore when identifying a user by display name.

## User Directives
1. **[2026-12-01] Never read or modify `Todo.md` or `project_docs/If_You_Are_An_AI_Dont_Look_Inside.md`**
   Do instead: skip those files completely unless explicitly asked.
