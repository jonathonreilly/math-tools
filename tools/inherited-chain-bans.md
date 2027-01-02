---
name: Hereditary exclusions from a missing chain extension
does: Trade witnesses that disappear on restriction for forbidden labeled chains that persist.
use_when: Small induced configurations must retain information about chains in their parent order.
kind: local-to-global
field: Discrete geometry
status: proved
checked: Extension sign and restriction argument by Codex (hand check)
source: https://hexagonmath.org/2612.09518v2 §§2, 4–6, 11 (Middle points and What was checked)
found: 2026-12-29
---

## Statement

PROVED local lemma, independent of the large search. Let a finite total order carry signs on triples. For $i<j<k<l$ require at most one sign change along $ijk,ijl,ikl,jkl$. Call a homogeneous positive sequence a cup and a negative one a cap. Suppose no six-cup exists. Mark points $q$ starting and ending five-cups which neither start nor end a five-cap. Label $U$ the points ending no homogeneous five-chain, $Z$ those starting none. In **any** induced subset, keeping the original labels, there is no four-cap from $Z$ or a marked point to a marked point, nor from a marked point to $U$ or another marked point. Reverse signs for the dual statement with no six-cap.

## Why it works

CHECKED. Equal signs on consecutive triples propagate to all triples by the four-point rule. Given a cap $p,v,w,q$, append the next vertex $c$ of a five-cup beginning at $q$ in the parent. Positive $wqc$ makes a six-cup starting at $w$. Negative $wqc$ makes a five-cap starting at $p$, impossible in the forbidden classes. Reverse for the other orientation. Save only the resulting prohibitions. Subsets cannot acquire a prohibited chain even if $c$ disappears.

## Limits

Do not reclassify points after deletion. The paper uses additional older hypotheses to assign labels and separate one- and two-sided formula families. CITED its verification discussion explicitly leaves the encoding and case coverage outside the formal reduction. I did not replay the SAT certificates.

## Tried on

- Yang–Mills (2026-12-29), ARGUED. No comparable hereditary sign rule found.
- Erdős–Szekeres convex polygon problem (2026-12-29), ARGUED, open. Test the analogous one-step extension at the next forbidden length before enumerating labeled orders. Discard any proposed clause requiring a positive witness to remain in a subsample.
