---
name: From averaged to uniform directions by inducing on a multiplier
does: Upgrade a small mean exceptional probability to a uniform bound across a finite family of directions.
use_when: A skew product pauses between updates and each active update applies the same permutation.
kind: multiscale
field: Ergodic theory and p-adic fractal geometry
status: proved
checked: Codex checked the first-return calculation, finite index and the tail of the first hit by hand.
source: https://doi.org/10.5281/zenodo.25646594 §§6–7, pp. 29–36 and §17.6, pp. 110–111, Lemmas 6.3 and 17.10
found: 2026-12-26
---

## Statement

PROVED, finite permutation version. Let \(T\) preserve an ergodic probability \(\mu\), \(A\) have positive measure, and \(P\) permute a finite direction set \(G\) with every cycle of size at least \(|G|/C\). Suppose bad sections \(B_v\) satisfy \(1_{B_v}(x)=1_{B_{P^{1_A(x)}v}}(Tx)\) almost surely. Put \(\delta=|G|^{-1}\sum_v\mu(B_v)\) and \(\tau=\inf\{j\ge0:T^jx\in A\}\). Then
\[
 \max_v\mu(B_v)\le\mu(\tau>J)+(J+1)C\delta\quad(J\ge0\text{ integer}).
\]
For a sequence on the same base and active set with bounded \(C\), vanishing average implies vanishing maximum.

## Why it works

CHECKED. First return to \(A\) applies \(P\) exactly once and preserves conditional measure. Hence \(\mu(A\cap B_v)\) is constant along cycles and at most \(C\delta\). Before the first hit the label stays fixed. Sum the pullbacks for hits through \(J\), then use ergodicity for the tail. No independent labeling assumption enters.

For the binary digit shift paired with \(y\mapsto y/2\) on even inputs and \((3y+1)/2\) on odd ones, line slopes multiply by 3 exactly on the odd branch. On units modulo \(2^k,\ k\ge3\), multiplication by 3 has two cycles since \(v_2(9^{2^j}-1)=j+3\) by successive squaring. In the inverse limit the induced ergodic slope law is Haar on one coset of the units congruent to 1 or 3 modulo 8. A slope ball of radius \(2^{-i}\) has mass at most \(4\cdot2^{-i}\). Two points separating at digit \(l<n\) then match in projection to level \(n\) with slope probability at most \(4\cdot2^{l-n}\) under the independent slope law.

## Limits

The tube estimate under the product law needs a relative entropy comparison for the actual joining. First-hit tails need uniform control if the base varies. Multipliers \(\pm1\) lose the bounded index. I did not check all entropy limits, extensions or computational appendices. No integer orbit conclusion follows.

## Tried on

- Furstenberg-type projection problems (2026-12-26) PROVED use for the paper's measure theorem. ARGUED test for other systems is whether a return word induces one large-cycle permutation.
- Yang–Mills (2026-12-26) ARGUED, failed as a sector shortcut. Charge sectors preserved separately by transfer would have singleton orbits, and the invariant bad-event identity is missing.
