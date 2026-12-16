---
arc: arc06-reliable-contracts
status: proposed
version: "0.1"
---

# Reliable renderer and delivery contracts

Proposed by Arc 05 on 2026-12-16. Diagnosis is recorded in Arc 04 before
repairs. This plan is reviewable future work, not a fix assignment or release.

Outcome: the existing public renderer and its published shape are dependable
before a reactive runtime grows on top. Resolve accepted rendering defects,
public metadata/license/documentation inconsistencies, declaration/export
failures, unintended package contents and relevant normal-entrypoint gaps.
Keep upstream CLI-generated defects owned by Lykn; repair authoritative
inputs or the owning generator, never edit generated files to pass checks.

Prerequisites: Arc 04's original CC reports and CDC disposition register;
Duncan's adoption of repair scope; a decision on intended license before
changing license declarations/text. Historical Apache intent and current MIT
text are evidence to reconcile, not permission to choose a license silently.

Candidate slice boundaries after adoption:

1. Renderer/public-contract fixes, with focused regression cases grounded in
   accepted findings. Decide intentional policies separately from defects.
2. Packaging/declarations/metadata, coordinated with owning Lykn fixes where
   needed; clean staged-consumer and permitted publication dry-run checks.
3. Normal check/CI/documentation composition, including format-check coverage
   if adopted, failure propagation and truthful unrun hosted/auth checks.

Do not merge independent fixes blindly, upgrade unrelated language policy,
publish packages, implement new reactive APIs or take Project 07's chapter/app.
Each implementation slice requires CDC+CC, source branch `codex/...`, explicit
path commits and independent verification. No detailed CC prompt is issued yet.

Acceptance lives in `ledger.md`; evidence belongs to future owning slices.
Preserve all accepted findings with a fix/defer/upstream/decision disposition
and validate any newly pinned toolchain against both build/test and packaging.
