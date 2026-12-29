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
