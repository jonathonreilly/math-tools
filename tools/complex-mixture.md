---
name: Complex extrapolation from a positive mixture box
does: Extend a bound for a total-degree coefficient on positive mixtures to complex weights at a cost independent of the number of components.
use_when: Taylor coefficients are low degree in mixing weights and positivity only holds on a real box.
kind: bound
field: Approximation theory and probability
status: proved
checked: Codex checked the two-line argument and derived a sharper common-ellipse bound by hand. The sharper constant is local to this entry.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000101-quantum-advice-collision-bound/quantum-advice-collision-bound.pdf §6.5, proof of Lemma 6.16, steps 1–2, pp. 19–20
found: 2026-12-22
---

## Statement

**PROVED** (step 2, rescaled). Let $P$ be a complex polynomial of total degree at most $j$ in $m$ variables, $a_i>0$, and $|P|\le M$ on $\prod_i[0,2a_i]$. Then on $|p_i|\le a_i$ the paper gives $|P(p)|\le39^j M$. For mixtures put the residual weight $1-\sum p_i$ in a distinguished first component, with $2\sum a_i\le1$. The polynomial is in the remaining weights.

**CHECKED** (sharpening here). One may replace $39$ by $2+\sqrt3$. If the order-$j$ coefficient of a series satisfies these hypotheses with bound $M_j$, the complex series is absolutely dominated by $\sum_j M_j((2+\sqrt3)|t|)^j$ wherever the latter converges.

## Why it works

**PROVED**. In the source a generating function has exponent whose constant term is independent of the weights and whose positive-order coefficients are affine. Expanding the exponential gives degree at most $j$ at order $j$. The paper varies the real and imaginary directions in two univariate steps of radius three, each costing $(3+\sqrt{10})^j$.

**CHECKED**. Scale to the unit cube $[-1,1]^m$ by $z_i=p_i/a_i-1$. Then $|z_i+1|+|z_i-1|\le4$, so all coordinates lie in the ellipse with semiaxes $2,\sqrt3$. Set $\rho=2+\sqrt3$. Choose real $u_i,v_i$ with $u_i^2+v_i^2\le1$ and $z_i=2u_i+i\sqrt3\,v_i$, with $i$ in front of the radical denoting the imaginary unit. Use the same Laurent parameter for all coordinates,
$$
 z_i(w)=u_i(w+w^{-1})/2+\mathrm i v_i(w-w^{-1})/2 .
$$
On $|w|=1$ these are real and in $[-1,1]$, and at $w=\rho$ give the target. Total degree makes $w^{-j}P((a_i(1+z_i(w)))_i)$ holomorphic outside the disk including infinity. Apply the maximum principle. The univariate Chebyshev polynomial at $-2$ has magnitude $(\rho^j+\rho^{-j})/2$, so the exponential base cannot be lowered uniformly in $j$.

## Limits

**CHECKED**. Per-variable degree would multiply the exponent by the number of variables. A bound at a few probability vectors is insufficient. A growing number of weights is harmless only while the real estimates on the corresponding boxes stay uniform.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED**, open for extending a positive-mixture estimate on connected coefficients to small signed changes in a blocked action. Test the degree before taking logarithms and check the zeroth-order partition factor is independent of the mixture. If the real coefficient radius shrinks with the lattice spacing, extrapolation cannot restore it.
- Lee–Yang zero problems (2026-12-22) — **ARGUED**, untested. This can transport a convergent log expansion, provided the positive box has uniform coefficient estimates. Positivity of partition values alone fails that test.
