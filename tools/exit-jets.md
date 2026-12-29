---
name: Trilinear decomposition by the time of a memory exit
does: Decompose the mixed cubic part of a scalar computation into four tensors per segment with three simultaneous rank bounds.
use_when: Incoming mixed terms already have high rank and processors communicate in both directions.
kind: algebraic
field: Algebraic complexity
status: proved
checked: Codex checked nilpotent inversion, causal substitution and the source-exit rank count. No audit of spectral pricing or border claims.
source: https://doi.org/10.5281/zenodo.25655419 §4.1 pp. 14–17, Lemmas 5–7, determinant example in Lemma 8
found: 2026-12-26
---

## Statement

PROVED. Fix an algebraically closed field of any characteristic and a finite, causally ordered arithmetic execution computing one scalar by field operations. All divisions are regular at $X_0$. Initial words are constants or inputs under $X=X_0+L_1(A)+L_2(B)+L_3(C)$, each $L_i$ linear on its own disjoint variable block. Each processor holds at most $M$ words. Cut each local execution into consecutive segments. A segment with $L$ loads/receives and $S$ stores/sends has $u=M+L,v=M+S$. Values crossing a segment boundary are counted among retained words, stores or sends. The output is a final word.

The coefficient tensor of multidegree $(1,1,1)$ is a sum of four tensors per segment, with mode flattening ranks bounded respectively by
$$(u,u,u),\quad (u,u,v),\quad(u,v,u),\quad(v,u,u).$$
Zero summands are allowed. For two input blocks and a list of scalar outputs stacked as the third mode one tensor of bounds $(u,u,v)$ per segment suffices.

## Why it works

CHECKED. Set all products of two variables from the same block to zero. The positive-degree ideal has fourth power zero, so $(1+z)^{-1}=1-z+z^2-z^3$. Let $U_i$ span block-$i$ linear parts of external inputs, dimension at most $u$. A pair coefficient at an exit is a scalar combination of earlier external pair coefficients plus a fresh $\delta_{ij}$ in $U_i\otimes U_j$. A triple coefficient is a scalar combination of earlier triples, plus earlier pairs times linear forms in the missing block, plus a fresh tensor in $U_1\otimes U_2\otimes U_3$. These rules follow by multiplication of disjoint degrees and survive unit inversion.

Order individual exits globally, including retention, so the inherited systems are strictly triangular even when segments overlap. Substitute triple equations backward, then pair equations. Regroup by the **exit that created** each fresh pair. All later uses of that pair give a single accumulated third vector. There are at most $v$ exits at its origin. This gives the three asymmetric bounds. For example, in $\det(X_0(I+N))$ with invertible regular $X_0$ and $N$ supported in blocks $12,23,31$ by $A,B,C$, the only contributing permutations are positive three-cycles. The target is $\det(X_0)\operatorname{tr}(ABC)$ even in characteristic three.

## Limits

These are flattening dimensions, not tensor rank or numerical error. A preloaded nonlinear advice word could supply an uncharged pair. The lemma does not need the cited exponent or the price functional used later to deduce communication bounds.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. Mixed source derivatives of a compressed partition computation might violate these rank bounds. A high-rank tensor can have arbitrarily small norm, so this cannot certify a gap.
- Matrix multiplication complexity (2026-12-26) — ARGUED, try to rule out memory-efficient determinant schemes by pricing all four shapes with one lower-bound functional. A single cheap asymmetric shape may remove the obstruction.
