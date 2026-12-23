---
name: Rank budget for a randomized zero test
does: Replaces a pointwise error probability by a rank loss between filtered quotients.
use_when: There is no probability law on actual solutions and the surviving directions are measured by dimension.
kind: algebraic
field: Proof complexity
status: proved
checked: Reader checked the two multiplication maps, conditioning on a coefficient column and the terminal kernel argument by hand. No check of the full lower bound.
source: Filtered spaces and one gate https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000170-frege-mod-p-pigeonhole/tex/rank.tex#L5-L76 | Steps 4–5 https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000170-frege-mod-p-pigeonhole/tex/rank.tex#L132-L157
found: 2026-12-22
---

## Statement

PROVED · Take functions on a finite set over \(\mathbb F_p\), \(p\) prime, with nested subspaces \(I_k\subseteq B_k\) (both filtrations increasing), \(1\in B_0,\ B_iB_j\subseteq B_{i+j},\ B_i I_j\subseteq I_{i+j}\). Put \(Q_k=B_k/I_k\). For a finite collection \(\Gamma\) of Boolean-valued functions in \(B_j\), integers \(j,k\ge0,\ t\ge1,\ \Delta\ge(p-1)tj\), there is a Boolean \(Z\in B_{(p-1)tj}\) with
\[
1-Z\in\sum_{g\in\Gamma}B_\Delta g,\qquad
\sum_{g\in\Gamma}\operatorname{rank}(gZ:Q_k\to Q_{k+4\Delta})
 \le |\Gamma|p^{-t}\dim Q_{k+2\Delta}.
\]
The maps are multiplication followed by passage to the indicated quotient.

## Why it works

CHECKED · If Boolean \(e_i\in B_s\) have disjoint supports, combine \(f_i\) into \(\sum e_i f_i\in Q_{k+s}\), then split by multiplying by each \(e_i\) into \(Q_{k+2s}\). The composite is diagonal with entries \(e_i\). Their ranks sum to at most the intermediate dimension.

Choose \(t\) independent uniform linear combinations \(L_i\) of the inputs. Put \(Z=\prod_i(1-L_i^{p-1})\). Expansion gives the ideal inclusion. Freeze every coefficient except the column of one \(g\). Where \(g=1\), precisely one column makes every \(L_i=0\). Thus the \(p^t\) possible \(gZ\)'s are disjoint and lie in \(B_{2\Delta}\). Average, then sum over \(g\) before selecting coefficients.

To use the budget, if \(1\in I_u+\sum_e B_u e\) for the errors \(e\), their common kernel into \(Q_{k+4\Delta}\) dies in \(Q_{k+4\Delta+u}\) by multiplying this identity by a representative. Hence the rank of the transition is at most the sum of error ranks.

## Limits

CHECKED · The transition need not be injective. Compare with its actual surviving rank. Low pointwise error alone gives no rank estimate. The note uses separate approximations to successive prefix conjunctions and telescopes their differences to avoid paying degree per inference.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, no direct use. Even one exceptional direction can carry a near-vacuum state. Kill any rank-only transfer by putting eigenvalue \(1-\varepsilon\) on that direction.
- Bounded-depth Frege with composite moduli (2026-12-22) · ARGUED, open as a transfer. Test whether the disjoint error fibers survive nonunits before using the argument over a ring.
