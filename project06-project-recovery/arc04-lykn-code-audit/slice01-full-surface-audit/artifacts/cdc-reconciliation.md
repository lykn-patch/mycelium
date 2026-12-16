# CDC reconciliation and finding dispositions

Reviewed by Sofie, 2026-12-16. Audit source remains Mycelium main
`e47f09e12cfde87594ed41c98645cc7bd3d8248a`; local compiler source remains
`c12e0da7373079be16b7f06a6cf45687a486242c`, Lykn 0.6.0. The fresh assigned CC
performed the diagnosis. CDC authored the earlier Arc 03 entrypoint changes;
CC audited those alongside Claude-originated code. No authorship is treated
as correctness evidence, and this review does not claim independent acceptance
of all earlier recovery arcs.

## Verdict and preservation

The audit packet meets its diagnosis assignment. Accept all **11 findings
for follow-up planning: six Medium, five Low, no High/Blocker**. No finding is
fixed by this verdict. No source changes, upstream edits, publication, push,
hosted CI or license choice occurred. Claims about authenticated publishing,
typed installation and actual browser parsing remain bounded as below.

CC froze 40 payload files plus `SHA256SUMS.txt` in its temporary return and
released source generated-output ownership before CDC checks. All 40 copied
payloads verify against the original manifest (`cdc-original-integrity.log`).
The original reports, log, probes, inventory and captured generated witnesses
are unchanged. The manifest covers CC originals, not these additional CDC
records. Captured generated files are audit witnesses, not package source or
handwritten fixes. An initial checksum command from the wrong directory failed;
the corrected check from this artifact directory passed all 40 entries.

## What CDC actually checked

- Read all four original reports and the distinct command outcomes in CC's
  log; compared its indexed 22-file blob inventory against current `git ls-files
  -s` (identical). Reviewed coverage/scales, exclusions, guideline identities,
  counts, negative findings and the complete S01–S07 handoff. CC's full-guide
  reading record is attested by CC; CDC did not pretend to reread all 12,928
  guide lines as a second audit.
- Recompiled and reran CC's public-entry renderer probe using the real local
  CLI after the ownership handoff. Both exits are zero. Upper/mixed-case void
  tags reproduce invalid end tags/accepted children; lowercase rejects. Escapes,
  invalid-name/value failures, nullish/zero/empty values, array classification,
  dashed-key behavior and frozen-input observations also reproduce.
- Repeated real `lykn fmt --check` for all eight explicit source paths. Exit 1
  identifies only `packages/mycl-html/tests/escape_test.lykn`. No writes.
- Inspected live generated build/dist declarations, both package metadata and
  file populations, and owning `dist.rs` stub/root-copy/npm-generation code.
  The build barrel omits html, dist stubs self-reexport, npm has no declaration
  export/inclusion, root README is copied over local docs, repository metadata
  is hardcoded, and JSR's snapshot includes tests/bookkeeping. Byte comparison:
  root README equals staged HTML README; local package README differs; staged
  LICENSE equals source MIT text. Source Apache declarations disagree.
- Read actual Make remote/push loops and shared CI/publish setup. Git failure
  statuses are followed by successful echo without propagation. This is
  decisive shell control-flow evidence; no remote mutation was executed.
  Confirmed generated attribute `[...p, fragment]` copies the growing prefix;
  did not rerun noisy timings as if they were a production benchmark.
- Checked the normative HTML parser textarea rule: it discards an initial LF
  after opening textarea. The serializer's one-LF output is reproduced; no
  browser was run by either contributor. This supports the bounded content-loss
  finding and leaves actual browser regression proof to remediation.
  [HTML parser rule](https://html.spec.whatwg.org/multipage/parsing.html#parsing-main-inbody)
- Rechecked source HEAD and empty tracked/index diffs, unchanged lock hash
  `09a930324cdd75fd4d49c78f151ede814db8f094628e6eb8414e0737a4230a98`, and
  retained stash `54425c81f3d24b3b3fe7af065e5ddd5755dd32c7`. Project 07 remains
  protected untracked work; no file from it is staged in this packet.

CDC reproduction command output is `cdc-validation.log`. CC independently
executed full checks and clean-output checks (43/43), dist, real JSR/npm
dry-runs and staged consumer. CDC inspected their logs/results instead of
needlessly repeating successful full checks without a source change.

## Complete confirmed-finding register

Acceptance below means accepted diagnosis and ownership, not authority to
implement. The source reports retain exact locations and discriminating checks.

| Finding | Severity | CDC disposition / owner / next gate |
| --- | --- | --- |
| LYKN-001 mixed-case void identity | Medium | Accepted; Mycelium renderer, proposed Arc 06. Case-insensitive membership, all 13 void names/children/attrs/non-void controls. |
| LYKN-002 initial textarea LF | Medium | Accepted against actual output + normative parser; Mycelium, Arc 06. Browser value/content regression proof required; no raw-text escape hatch inferred. |
| LYKN-003 quadratic attribute copying | Low | Accepted bounded performance/idiom issue; Mycelium, Arc 06. Preserve validation/error order and measure scaling; no noisy timing threshold. |
| LYKN-004 format drift | Low | Accepted real check failure; Mycelium, Arc 06. Real formatter and possible non-writing CI gate after scope adoption. |
| TOOL-001 license inconsistency | Medium | Accepted metadata inconsistency; Duncan decides intended license/attribution, then Mycelium Arc 06 aligns authoritative inputs. No automatic relicensing. |
| TOOL-002 public declaration delivery | Medium | Accepted artifact defect; owning Lykn compiler/dist generator, then reviewed Mycelium pin adoption in Arc 06. Typed install/consumer proof remains required. |
| TOOL-003 overwritten package README | Medium | Accepted; Lykn dist generator should prefer package-local docs; Mycelium adopts and checks both members. |
| TOOL-004 wrong repository metadata | Low | Accepted; Lykn config/generator ownership plus Mycelium authoritative metadata/adoption. No generated-file edits. |
| TOOL-005 JSR tests/bookkeeping payload | Low | Accepted; Lykn publish population/config boundary, Mycelium declares expected payload. Preserve source tests/public runtime graph. |
| TOOL-006 masked Git failures | Medium | Accepted static control-flow proof; Mycelium Make, Arc 06. Disposable real local repositories for correction verification, no external pushes. |
| TOOL-007 stale status versions | Low | Accepted; Mycelium docs, Arc 06. Align without implying a new release. |

No severity overrides or rejected findings. One report inconsistency (21 versus
22 Make targets) was returned to CC and corrected **before** freezing originals:
21 targets inspected; 20 expanded with `make -n`, help read fully. No completed
original was silently edited during reconciliation.

## Questions have owners too

| Questions | Disposition / re-entry |
| --- | --- |
| LQ-01 array/fragment grammar | Arc 07 design: explicit node/sequence/dynamic-site grammar before changing current arrays-of-elements behavior. |
| LQ-02 trusted template structure, URL/event values | Arc 06 docs and Arc 07 event design: document trust boundaries; escaping is not sanitization. No invented universal untrusted-template guarantee. |
| LQ-03 raw-text/obsolete contexts | Arc 06 contract decision before expanding support; preserve intentional script/style escaping until an explicit policy changes it. |
| LQ-04 dashed attribute authoring | Arc 06 consumer examples, Arc 07 attribute/property API. Account for actual keyword conversion; no blanket camelCase rewrite. |
| LQ-05 attrs/number/void-null limits | Arc 06 document current subset; any narrowing/widening requires explicit API decision and cases. |
| LQ-06 depth/cycles | Document current supported ingress; reopen only for a concrete untrusted/deep-tree requirement or reproduction. No speculative traversal rewrite. |
| TQ-01 JSR authentication | Arc 06 pre-publication investigation: verify actual pinned Deno token/OIDC path. Dry-run cannot resolve it; no real credentials/upload used. |
| TQ-02 direct default CLI test path | Arc 06 entrypoint/docs decision; Make selects all 43 correctly, bare CLI default fails. |
| TQ-03 inherited permission/slow-type policy | Lykn owner policy with evidence; Mycelium must not claim strict type/least-permission verification from wrappers that add -A/--no-check/--allow-slow-types internally. |
| TQ-04 install/hosted execution limits | Re-enter before typed-consumer/publication or platform claims: real install/type check and hosted Linux/browser checks remain unrun. |
| TQ-05 generic installation prose | Arc 06 distinguish Lykn import management from other Deno/npm consumer instructions. |

## Composition and next work

Audit source and local toolchain match Arc 03's final state exactly. Arc 05
consumes these recorded constraints in `arc05-reactive-vision/artifacts/roadmap-proposal.md`
(from the project root). It proposes Arc 06 remediation before relying on the
current public package shape, then small reactive/browser capability arcs.
It does not turn missing future features into audit defects.

Htmx stays separate. Project 07 owns the book chapter, functional demo and any
feedback. No concrete completed Project 07 coordination packet was available
when this pass was written; its active v0.1 plan and user clarification supply
context only. Later feedback has an explicit intake/ownership contract in Arc 05.

Audit acceptance is complete for this diagnosis packet. Source repair, license
selection, reactive API adoption, release/authentication and broader recovery
project acceptance are separate, still-open outcomes.
