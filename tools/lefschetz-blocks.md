---
name: Reading graded elementary divisors from Lefschetz symmetry
does: Recover exact divisibility layers from a graded cokernel with a centered Lefschetz action.
use_when: Several isomorphic constituents make it unclear how much changing a lift can raise its order.
kind: algebraic
field: Representation theory
status: proved
checked: CHECKED by Codex by constructing the primitive decomposition and pulling back the relations.
source: https://arxiv.org/pdf/2612.41021v1 — §6, Lemmas 6.1 and 6.3, (6.4)–(6.6), §7 Lemma 7.2
found: 2026-12-26
---

## Statement

PROVED. Let $S=\mathbb C[t]$, $\deg t=2$, and $J:F\to G$ be an injective degree-zero map of finite graded free modules. Modulo $t$, assume $F$ has only nonnegative degrees and $G$ only nonpositive ones. Suppose $C=\operatorname{coker}J$ has finite length and $t^r:C^{-1-r}\to C^{-1+r}$ is an isomorphism for every $r\ge0$, with superscripts denoting degrees. Then $J$ splits homogeneously into blocks $e_k\mapsto t^k f_{-k}$ where subscripts denote generator degrees, $k\ge0$. In $F/tF$ the classes admitting a lift mapping into $t^jG$ are precisely the sum of generator spaces in degrees $k\ge j$.

## Why it works

Split off unit entries, necessarily in degree zero. CHECKED. In degree $-1-r$, the subspace $tC^{-3-r}$ maps isomorphically onto $C^{1+r}$ under $t^{r+1}$ by the $r+2$ hypothesis. Split off its complement $\ker t^{r+1}$. Each primitive generator starts a string of length $k=r+1$ in degrees $-k,-k+2,\ldots,k-2$, by injectivity up to the reflected degree. Reflecting the lower degrees exhausts the upper ones. Lift starts to a homogeneous basis of $G$ by graded Nakayama. The relations $t^k f_{-k}$ are a free basis of the image. On each block divisibility requires a coefficient in $t^{\max(0,j-k)}S$.

## Limits

Symmetry of dimensions alone does not give the isomorphisms. For instance two one-dimensional spaces in degrees $-2,0$ with zero action have symmetric dimensions and no length-two string. The source obtains the isomorphisms geometrically using CITED hard Lefschetz results. The geometric comparison of flag and residue pairings was not independently checked.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, no use seen. A grading on representation labels does not by itself supply a degree-two raising map with reflected isomorphisms on a finite cokernel.
