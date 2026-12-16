# CC assignment: renderer contracts

You are the ONE assigned CC implementer for Mycelium Project06 Arc06. Duncan
explicitly selected gpt-6-luna High; CDC uses gpt-6.1-sol High. Do not spawn
additional agents or substitute settings. Read back assignment and semantic
ambiguities before implementation. CDC owns design/independent review; your
self-checks are attested. Work this slice, return for review, then await next
preserved slice/iteration prompt. Five repair iterations maximum per slice.

Source /Users/oubiwann/lab/lykn/mycelium/.worktrees/arc06-contracts, branch
codex/project06-arc06-contracts, baseline e47f09e. Inspect status/worktrees.
You exclusively own source mutation/index/generated output until handoff.
CDC owns planning; write only needed evidence in this slice's artifacts/.
Read source AGENTS and planning README/AGENTS, governing arc/slice plan/ledger,
frozen Arc04 original Lykn report and CDC reconciliation (never edit originals).
Read /Users/oubiwann/lab/lykn/lang/.worktrees/0.6.x/skills/lykn/SKILL.md and
actual docs/guides/09-anti-patterns.md first; relevant core idioms, values,
API/types/functions, performance, testing/CLI sections; pinned docs/philosophy.md.
Load testing skill. Inspect full current renderer and tests before changing.

Research tooling authored for Lykn MUST use Lykn for helpers, scripts,
orchestration, validators, evidence/JSON/command-construction logic. Do not
author logic in Python, Ruby, handwritten JS/Node or another scripting language.
Shell only direct invocation/simple filesystem lifecycle, never substitute
logic. No Python execution permitted. Browser scripts authored Lykn then
compiled. Generated JS remains ignored under target/ and never hand-edited.
Native Lykn application commands; Cargo toolchain bootstrap allowed. No silent
allow-dirty/force/no-verify/unsafe/skip-checks/permission expansion. No pushes,
external messages, publication, release or remote CI. Preserve main/stash and
other projects/worktrees. Ignored Makefile.local can set:
CARGO=/Users/oubiwann/.cargo/bin/cargo
DENO=/private/tmp/lykn-p09-s01-tools.ehSZ5Z/deno
LYKN_SOURCE=/Users/oubiwann/lab/lykn/lang/.worktrees/0.6.x
Use make bootstrap to create matching local binary/macros; source pin remains
c12e0da7373079be16b7f06a6cf45687a486242c for this slice.

## Binding behavior and engineering route

1. LYKN-001: validated tag names have ASCII case-insensitive void membership;
output retains supplied spelling. Test all13 void names lower/upper/mixed,
empty/attrs and actual/null child positions (all child positions still reject).
Nonvoid mixed div/custom tag retains closing tag and spelling. Public mod.js.
2. LYKN-002: render/join all children first; for case-insensitive
textarea/pre/listing identity with leading LF, prepend exactly one LF before
serializing. Zero LF/empty content unchanged. Test0/1/2 LF, split empty/null
children, nested numeric/null-first sequences; preserve string-first array
grammar. Ordinary p/div and raw script/style escaping unchanged. A child
element before LF receives no compensation. Real browser required below.
3. LYKN-003: map Object.entries once into validated fragments then join once.
Callback validates name first then value; true bare, false/nullish empty,
string/number escaped, all other types Error with existing messages. Preserve
entry order and inputs. Avoid reduce/conj prefix copies. Tests:0/empty/NaN/
Infinity/null/undefined/booleans/invalid classes, dashed string keys, errors,
frozen nested input. Bounded scaling same128/512/2048/8192 sizes with length
assertions; timings descriptive, no millisecond correctness threshold.
4. LYKN-004: real lykn fmt -w on authorized sources/tests and fullpopulation
format-check; keep all43 existing tests and run full real normal checks.

Browser oracle must be actual engine. Discover Safari/WebDriver or headless
Chromium; isolated dependency setup in target/ or temporary paths authorized.
Practical route: Lykn browser assertion source compiled to JS; HTML fixture;
headless --dump-dom or WebDriver; Lykn driver checks explicit failure/success
summary. Assert textarea.value/textContent and pre/listing.textContent across
above cases; demonstrate pre-fix/negative witness fails. JSDOM/string checks
are not browser proof. Surface concrete setup failures while continuing other
scope if actual prerequisite unavailable. Do not infer all browser behavior.

## Commit and return

Authorized source paths: packages/mycl-html/render.lykn,
packages/mycl-html/void-elements.lykn,
packages/mycl-html/tests/render_test.lykn,
packages/mycl-html/tests/void_elements_test.lykn,
packages/mycl-html/tests/escape_test.lykn. A new focused public regression file
under packages/mycl-html/tests/ is allowed after reporting its path to CDC.
No Make/docs/license/upstream changes yet. Explicit git add and git commit
--only path lists, both contiguous trailers:
Co-authored-by: Codex <noreply@openai.com>
Co-authored-by: Billo AI <ai-engineering@billo.systems>
CC commits source even before independent acceptance per Expedited Mode.
Record actual commands/exits/warnings/failures/counts in artifacts/cc-validation.log;
needed probe Lykn sources alongside. Return commit, row evidence, browser
identity/counts, limits and source/output ownership release. No ledger edits
or self acceptance. No fakeCLI, no weakening gates to get green.
