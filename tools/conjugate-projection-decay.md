---
name: Multiplicative decay from conjugate subgroup averages
does: Extract one damping factor per active tensor component using two legs separated by a common rotation.
use_when: A single average leaves many invariants but a conjugate average removes them.
kind: decay-and-gaps
field: Random walks on groups
status: proved
checked: Codex derived an explicit two-projection constant and tested the abelian obstruction by hand
source: https://arxiv.org/abs/2612.35427 §5.3, Lemma 26, pp. 15–16
found: 2026-12-22
---

## Statement

PROVED for linked cube permutations. CHECKED quantitative sufficient version. On each active Hilbert factor let \(P,Q\) be orthogonal projections satisfying \((I-P)+(I-Q)\succeq\delta I\), with the same \(\delta>0\) on every factor. Write \(E_P(s)=P+e^{-s}(I-P)\). On \(m\) active factors,
\[
 \left\|\bigotimes_{i=1}^m E_{Q_i}(s)E_{P_i}(s)\right\|
 \le [1-\delta(1-e^{-2s})/3]^{m/2},\qquad s\ge0 .
\]
The bound survives orthogonal direct sums with the same minimum active count and exterior contractions.

## Why it works

CHECKED. For unit \(x\) put \(y=E_P(s)x,\ u=\|(I-P)x\|,\ v=\|(I-Q)y\|\). Squared norm lost in the two legs is \((1-e^{-2s})(u^2+v^2)\). Since \(\|x-y\|\le u\), one has \(\delta\le u^2+(u+v)^2\le3(u^2+v^2)\). Multiply norms.

In a finite group use subgroup averaging for \(P\) and its unitary conjugate for \(Q\). Remove vectors fixed by the generated group. The remaining sum of complements is positive definite. In the paper disjoint pairs support short commutator words. Edge coloring pays a degree factor \(d\) in extracting comparison heat for each leg, so \(s\) is proportional to leg time divided by \(d\).

## Limits

The extraction uses commutation of the comparison generator with the true one and invariant sectors. Quadratic-form domination alone does not justify factoring exponentials. Generation gives no uniform angle over growing representations. I did not replay the cube's group computations.

## Tried on

- ARGUED — Yang–Mills (2026-12-22), open and worth a small test. On paired boundary representations take the diagonal subgroup and its conjugate by a relative holonomy. For abelian groups conjugation leaves the projector fixed, so on any retained diagonal invariant the gain is zero. For SU(2) first test a nearly central holonomy on two fundamentals. Uniform pointwise separation fails there. CHECKED by hand in the accompanying Wilson test. Conditioning on the exterior of one temporal line gives enough angular spread even after revealing the centered conjugacy classes in a mean-square estimate. Spatial plaquettes survive unchanged. Extraction on the physical transfer remains open.
