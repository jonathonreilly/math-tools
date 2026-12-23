---
name: Mutation tests with witnesses for weakened statements
does: Pair each fragile theorem clause with a concrete control that would become false after an intended weakening.
use_when: A statement can become easier or vacuous while all its downstream proofs still compile.
kind: computation-to-proof
field: Formal verification
status: tested-only
checked: CHECKED by Codex on one abstract change of quantifiers in work/Checks.lean. Did not run the source mutation suite.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000005-pq-voprf/tools/mutate-spec/README.md lines 3–11 | https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000003-fast-mlkem-mldsa/SOUNDNESS.md#assembly-targets lines 103–109 | https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000014-standards/README.md#evidence-that-the-definitions-match-the-texts Evidence that the definitions match the texts
found: 2026-12-22
---

## Statement

**CITED** as a testing procedure in 000005. **CHECKED** logical criterion. For the intended specification \(S\) and a chosen replacement \(S'\), supply a closed control \(C\) such that \(C(S)\) and \(\neg C(S')\) are provable in the same consistent base. Keep its expected observation independent of the changed definition. Then no correct recompilation of the control under that replacement can succeed. This says nothing about changes outside the chosen list.

## Why it works

A theorem \(P\Rightarrow Q\) may still compile after \(P\) is made impossible or \(Q\) empty of content. Freeze a witness for \(P\) and a concrete bad case rejected by \(Q\). For a change in quantifier order, freeze two runs indistinguishable in the permitted data with incompatible outputs. In [uniform factorization](uniform-factor.md) the two bit runs forbid a common map while separate maps exist by XOR cancellation. The local Lean declaration Reading.noCommon checks the negative half.

## Limits

A timeout, parser error or missing declaration is no proof that a clause matters. Record compile failures separately from semantic counterexamples. Surviving edits may be equivalent. A control reusing the changed specification to produce its expected answer can change in lockstep. The note reports testing, with partial coverage.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, useful for auditing.** Test the order of radius and cutoff in a seed statement. Use the synthetic predicate \(B(r,k)\iff k\le r\) on naturals. Every cutoff admits a radius, but no fixed radius admits infinitely many cutoffs. If a control accepts both formulations, it misses the quantifier error. No changes were made to LANE.
