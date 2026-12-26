---
name: Localization by commutators on a perfect subgroup
does: Turn separate one-point vanishing constraints into arbitrary finite zeros and an exact spike in a reduced power.
use_when: Admissible group-valued functions are closed under pointwise products but lack scalar cutoffs.
kind: local-to-global
field: Group varieties
status: proved
checked: Reader checked the finite union argument and reduced power, without checking the whole adjunction classification.
source: https://arxiv.org/pdf/2612.40062v1 §4, Lemma 4.4 and Theorem 4.5, pp. 6–7
found: 2026-12-26
---

## Statement

PROVED in the paper's variety. CHECKED abstract form. Let K≤G^ℤ under pointwise operations. Fix a perfect subgroup P=[P,P]≤G. If for each n≠0 every p∈P is f(0) for some f∈K with f(n)=1, then this holds with any finite set of forbidden nonzero indices at once. In \(\widehat G=G^{\mathbb N}/G^{(\mathbb N)}\), quotient by sequences eventually equal to 1, the image of a sequence of such functions can realize the diagonal copy of p at 0 and identity everywhere else. To infer admissibility in a target family require closure under collecting a sequence coordinatewise and composing with this quotient.

## Why it works

CHECKED. Let A(S) be the possible values at 0 with zeros on S. These are subgroups and \([A(S),A(T)]\subseteq A(S\cup T)\), since a commutator vanishes where either factor does. Finite products of commutators suffice by perfectness. Induct, then use the functions killing 0<|n|≤r in coordinate r. Every unwanted coordinate is eventually trivial while the value at 0 is constant. In the source P is the derived group, proved perfect under the no-Heisenberg hypothesis.

## Limits

Affine scalar functions on the integers allow one zero with any prescribed intercept over the reals, but two distinct zeros force zero intercept. There is no word-length or norm bound here.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, failed as a direct cutoff construction. SU(2) is perfect, but commutators of gauge transformations act trivially on gauge-invariant functions. For physical link moves, nested words need a separate uniform action cost.
