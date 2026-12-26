---
name: Simultaneous columnwise polar rounding
does: Turn individual tails of an orthonormal frame into simultaneous truncation errors with factor √2.
use_when: Only a few generators of an evolved product matter and the projected columns may lose rank.
kind: comparison
field: Fermionic simulation
status: proved
checked: CHECKED by Codex using a Gram matrix inequality including zero singular values
source: https://arxiv.org/pdf/2612.41324 · Appendix C, Lemmas 1–2 and (C4)–(C6), pp. 24–25
found: 2026-12-26
---

## Statement

**PROVED** for real columns. Let $Q:\mathbb R^m\to\mathbb R^N$ be an isometry and $P$ an orthogonal projection of rank at least $m$. One isometry $U$ into $\mathrm{ran}\,P$ satisfies, simultaneously for every column,
$$\|q_j-u_j\|\le\sqrt2\|(1-P)q_j\|.$$
For Hermitian generators with $\{\gamma_i,\gamma_j\}=2\delta_{ij}I$, put $c(v)=\sum v_i\gamma_i$. In an ordered product of $c(q_j)$ replacing all vectors by the corresponding $u_j$ costs at most the sum of these bounds in operator norm, counting repeats. For $\cos\alpha\,I+i\sin\alpha\,\zeta\prod_j c(q_j)$ with $|\zeta|=1$, multiply the product error by $|\sin\alpha|$.

## Why it works

**CHECKED.** Write $PQ=UH$ by polar decomposition, $H=(Q^*PQ)^{1/2}$. Complete the partial isometry isometrically on the kernel using the rank assumption. Then
$$(Q-U)^*(Q-U)=2(I-H)\preceq2(I-H^2)=2Q^*(I-P)Q.$$
This also works for every linear combination of columns. Since $c(v)^2=\|v\|^2 I$, telescoping a product loses no dimension factors. One entirely discarded column forces distance $\sqrt2$.

## Limits

The product estimate uses unit vectors and the Clifford relations. A prescribed orientation may need an extra unused column or a parity change (paper footnote 13). I did not verify the full circuit compilation.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), untested.** Could round retained boundary modes if their individual discarded tails already sum to a cutoff-independent small error. Test orthogonal high-frequency columns first. One fully lost required mode kills small error. The inequality is blind to the gauge group.
