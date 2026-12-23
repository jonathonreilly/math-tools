---
name: Common positive lift by square-root differences
does: Represent a family of positive matrices by nearly parallel compressions of one positive matrix.
use_when: Conditional averages are close in Frobenius norm and high-order coefficients must stay small without losing positivity.
kind: construction
field: Semidefinite extension complexity
status: proved
checked: Codex by hand, verified the difference inequality and compression, including singular matrices
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000154-matching-no-small-sdp/tex/proof.tex#L126-L167 (Three matrix lemmas and rank proof, steps 1–4)
found: 2026-12-22
---

## Statement

PROVED. For $M$ real symmetric positive semidefinite matrices $W_0,\ldots,W_{M-1}$ of order $r$ and $\Lambda>0$, set $p_0=e_0$, $p_s=e_0+\Lambda^{-1}e_s$ for $s>0$. There is a positive semidefinite $Mr$-square matrix $W'$ of rank at most $r$ with
$$W_s=(p_s\otimes I)^T W'(p_s\otimes I),\qquad
\|W'\|_F\le\|W_0\|_F+\Lambda^2\sum_{s>0}\|W_s-W_0\|_F.$$
The algebra works for complex Hermitian matrices with adjoints.

## Why it works

CHECKED. Stack $R_0=\sqrt{W_0}$ and $R_s=\Lambda(\sqrt{W_s}-\sqrt{W_0})$ vertically, then take $W'=RR^*$. The smaller Gram matrix $R^*R=\sum R_s^2$ has the same nonzero eigenvalues. For positive $A,B$ diagonalize $D=A-B$. On that diagonal $(A^2-B^2)_{ii}=D_{ii}(A+B)_{ii}$ has absolute value at least $D_{ii}^2$, proving $\|D^2\|_F\le\|A^2-B^2\|_F$. Apply to the roots. In iteration, average the next coordinate before lifting. Compression vectors do not depend on other coordinates, and a term using $k$ nonreference coordinates on one side gets $\Lambda^{-k}$.

## Limits

The norm charge accumulates and ambient dimension multiplies. Two close singular matrices need not have Lipschitz square roots. I did not replay Lean or verify the entire pseudo-expectation argument.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, open for S1a. Use reflected half-box Gram matrices conditioned on finite seam labels. Test the summed Frobenius deviations at one physical seam after normalizing by the same partition weight. Kill if the $\Lambda^2$ cost grows with the number of labels or if conditioning destroys the Gram form. The estimate alone is group blind.
- Semidefinite extension complexity of approximate matching (2026-12-22) — ARGUED, open for larger approximation error. Compare the discarded coefficient sum with the separating functional's margin.
