---
name: Recovering a missing moment by projective reduction
does: Seven rational projections of a signed measure on a plane cubic determine every moment through degree seven.
use_when: Interpolation misses one homogeneous coefficient and an annihilating support polynomial is available.
kind: computation-to-proof
field: Discrete tomography
status: proved
checked: CHECKED here, Lean kernel on the 1320 reduced cases and inverse row, hand check of reduction and lifting
source: https://arxiv.org/pdf/2612.31774v1 §§2–3 pp. 3–5, Lemma 2, Proposition 3 and Appendix A pp. 8–9
found: 2026-12-22
---

## Statement

PROVED. Let $\Lambda(f)=\sum_{p\in S}w_p f(p)$ on a finite $S\subset\mathbb Q^2$ with rational weights. Assume a nonzero cubic $P$ vanishes on $S$. Suppose for each of seven nonproportional rational normals $(u_i,v_i)\ne0$ the weights on every line $u_i x+v_i y=t$ sum to zero. Then $\Lambda$ kills all polynomials of degree at most seven. For the difference of unit masses on two sets of at most nine points each, the common cubic is automatic.

## Why it works

$F_j(U,V)=\Lambda((Ux+Vy)^j)$ vanishes at seven projective points, hence identically through degree six. To obtain a common cubic in the small-set case, interpolate on one set in the ten-dimensional space of cubics of degree at most three. Apply the moment equality to its square and pad its degree if needed. Now $F_7=c\prod_i(v_iU-u_iV)=c\sum_j\binom7j h_jU^{7-j}V^j$. If $a$ lists the leading cubic coefficients in increasing powers of $y$, test $P x^{4-r}y^r$ for $0\le r\le4$. This gives $cHa=0$, $H_{rj}=h_{r+j}$, $0\le j\le3$.

CHECKED rank is invariant under rational coordinate changes because $H$ represents cubic differentiation of the septic after invertible rescalings of the bases. Make representatives primitive at 11. While $k\ge4$ roots coincide modulo 11, move the class to finite $r$ and apply $(a,b)\mapsto(a-rb,11b)$, dividing by 11 within the class. Total pair determinant valuation drops by $\binom k2-\binom{7-k}2>0$. Three distinct residues now exist. Normalize to $0,1,\infty$ with determinant a unit. The four remaining unordered residues give 1,320 lists with multiplicities at most three. Nonzero rank-four minors modulo 11 lift, forcing $c=0$.

CHECKED [standalone Lean](../work/Septic.lean) and [receipt](../work/Septic-4.log). The kernel counts the lists and checks the Boolean minor test on all of them. It multiplies the four extra factors in pairs, then by $UV(U-V)$, divides by the binomial row modulo 11 and expands minors by pairs of columns. All three declarations report no axioms.

## Limits

The identification of the code with that rank argument is by hand. I did not replay the paper's formalization or the further classification of supports on cubics. Rationality enters before reduction. For arbitrary signed weights the square argument cannot conjure a cubic.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no direct use. A few Wilson moments lack the finite algebraic support hypothesis. Test any proposed use by finding a common annihilator before computing ranks.
- Discrete tomography for eight directions (2026-12-22) — ARGUED try the derivative rank first. A balanced split of four and four points gives zero drop in this descent and requires a separate case.
