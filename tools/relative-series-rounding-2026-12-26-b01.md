---
name: Relative integral rounding at high order
does: Round determinant-one series matrices with relative errors independent of size and preserve a doubled diagonal order when present.
use_when: Large matrix norms spoil absolute rounding but the input agrees with identity to high order.
kind: algebraic
field: Normed rings and symbolic dynamics
status: proved
checked: CHECKED by Codex for the cofactor repair, order preservation and product estimates
source: https://hexagonmath.org/2612.08351v1 · §9, first subsection on small multipliers. Earlier library source in the statement
found: 2026-12-26
---

## Statement

PROVED. In the real series algebra $\|a\|_r=\sum |a_j|r^j$, $0<r<1$, take an n by n determinant-one g congruent to I modulo $t^k$, $k\ge1$. Use maximum row sum of entry norms. For fixed n,r and large k there is an integral series matrix h of the same determinant and congruence with $\|g^{-1}h-I\|_r=O_{n,r}(r^k)$, also with entry-sum norm ([earlier source](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000181-shift-conjugacy-decidable/tex/words.tex#L88-L100), CITED via the library).

Extra hypothesis in §9. Suppose each diagonal deviation starts at $2k$. Set $\rho_j=r^j/(2(1-r))$, $u=4n^2\rho_k$, $v=4n\rho_{2k}$. For $u\le1/4$, $\rho_{2k}\le1/2$ one can take $h=Lg$ preserving both orders with $\|L-I\|\le2u$, $\|L^{-1}-I\|\le4u$. Individual diagonal deviations are at most $v+u^2$ and $v+9u^2$ respectively.

## Why it works

For the first version round gH degree by degree with multiplier coefficients in $[0,1)$ above the cutoff, then divide one column by the resulting determinant, an integral unit near one. CHECKED. For the refinement update each current row i with $I+e_i p$. Round the permitted coefficients of p into $[-1/2,1/2]$ to make the new row integral. The product with the current deviation uses earlier coefficients only. Start diagonal corrections at $2k$ and compensate immediately by scaling the last row by $(1+p_i)^{-1}$. On the last row take $p_n=0$. The sole unfinished diagonal entry is integral by determinant expansion against a cofactor with integral inverse and constant one.

Each of at most 2n factors costs $a=2n\rho_k$ in norm and $b=2\rho_{2k}$ on the diagonal. At step j the cross term costs at most $2(j-1)a^2$, giving $2ja$ and $jb+(ja)^2$ by induction. The Neumann bound and the product with the inverse give the stated inverse estimates.

## Limits

Outputs here can be infinite series. Left and right versions may differ. Neither absolute nor coefficientwise positive control follows. I did not check polynomial endpoint tracking.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use. Wilson unitarity and positivity are not enforced by the determinant constraint.
