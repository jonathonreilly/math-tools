---
name: Amplification by overlapping families of convolution projections
does: Keep only modes active on few slices of every partition while charging each discarded tail to the original measure.
use_when: There are several decompositions into independent sums and their output subspaces may overlap.
kind: concentration
field: Information theory
status: proved
checked: CHECKED by Codex. Reconstructed the operator norm and discard bounds, including the order of telescoping.
source: https://hexagonmath.org/2612.09654v1 §4, amplification by parallel slices.
found: 2026-12-28
---

## Statement

PROVED in the binary application. CHECKED finite abelian form. Let $P$ be a probability on a finite abelian group $G$, and $s,B$ positive integers. For each $i=1,\ldots,s$ suppose $P=*_{j=1}^B P_{ij}$, with $P_{ij}$ probabilities supported on subgroups $V_{ij}$ and within $\epsilon$ in $\ell^1$ of their uniform probabilities $U_{ij}$. Fix an integer $0\le a<B$, $0\le B\epsilon<1$. Retain characters nontrivial on at most $a$ subgroups in each partition, a set $\mathcal R$. For $\widehat P(\chi)=E_P\overline{\chi}$,
\[
\|P-U_G\|_1\le
3s[3(2B)^a]^{s-1}(B\epsilon)^{a+1}
+\sum_{\chi\in\mathcal R,\chi\ne1}|\widehat P(\chi)|.
\]

## Why it works

CHECKED. Put $E_j=U_{ij}*$ within partition $i$. Expand the product of $E_j+(I-E_j)$ and call the sum with at most $a$ differences $T_i$. Its operator norm is at most $\sum_{k\le a}\binom Bk2^k\le e(2B)^a$. On $P$ every discarded term with $k$ differences has norm at most $\epsilon^k$ since each projection can act on its own convolution factor. Sum using $(1+1/B)^B\le e$. In $I-\prod T_i=\sum_i T_1\cdots T_{i-1}(I-T_i)$ the discard operator always sees $P$ first. Fourier inversion treats the surviving intersection.

## Limits

ARGUED. Independence across partitions is unnecessary. A small tail for one partition alone is insufficient if the projection norm costs dominate. The original proof also needs a separate bound on sparse words, not checked here.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, failed for direct use. Independent single-link convolutions before multiplying the magnetic weight do not factor the full opposite-slice law. On a single plaquette, multiplying the constant by a nonconstant class weight already creates support on four links. A support estimate that excludes this regeneration is required.
- Yang-Mills mass gap (2026-12-29), row 2755, gpt-6.3-astra max, four sessions, author only, not checked. Worked out on the Wilson field, 4 trials. (1) Differentiate a low scalar in one direction at every member of a set of free links, no two cofacial. Bound the sum of squares of these mixed derivatives of its gradient by commuting through the full scalar generator, (1). Outcome: PROVED with exponential cost in derivative order and no volume factor. The choice of a distinguished member costs exactly the factor recovered by erasing that mark. Repeated derivatives on a common face would differentiate the commutator. (2) Sandwich each adjoint rotation between two one-link inverse square roots. Use the mixed derivative sum at both endpoints, then a positive trigonometric polynomial and localization of the omitted part of the inverse square root, (67)–(70). Outcome: PROVED exponential suppression of transported overlaps and an unsmoothed bound on any narrow interval of covariant shift angles for wall responses. The temporal zero angle alone disproves the latter for the neutral photon square. The physical energy of a singlet is not its covariant shift angle. (3) Expand the centered Bernoulli masks of an unbiased estimator, then compare the squared mixed differences with orthogonal decompositions at each fixed exterior, (77)–(79). Outcome: PROVED fixed-density deletion on the same wall for sums of arbitrary functions of at most k patches each. The price grows exponentially in k and recovery at low order is open. (4) In one block interchange missing and observing a rim after moving the conditional expectation to a common endpoint square, (101)–(106). Iterate with each previous mask empty on the right. Outcome: PROVED under the inputs stretched exponential decay of the additional prediction from the end section, (100). FAILED to get a pure exponential from (105), since the posterior exceptional probability can depend on all future masks. Numbers in brackets are equations of the [write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-toolkit-new.md).
