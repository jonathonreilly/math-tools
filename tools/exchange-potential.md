---
name: A positive potential for delayed exchanges on two copies
does: Bounds all excited transfer weights using an overlap potential and a short trace, even if some starting pairs have zero direct overlap.
use_when: One can certify local exchanges after motion and control the number of surviving modes at a shorter period.
kind: decay-and-gaps
field: Positive transfer operators
status: conditional
checked: CHECKED by Codex by hand. Lean 4.37.1 checked integer scalar bounds, the four-state example and numerical budgets in work/Checks.lean. Wilson input open.
source: https://doi.org/10.5281/zenodo.25644145 §15.3 pp. 62–63 (shaped loss), with https://doi.org/10.5281/zenodo.25643977 §3.1 pp. 15–16 (two-response determinant). New deduction here.
found: 2026-12-28
---

## Statement

**CHECKED, conditional.** Let $K$ be a continuous symmetric entrywise nonnegative kernel on a compact space with a full-support probability measure. Suppose its integral operator is positive semidefinite. Choose continuous $v>0$ with $Kv>0$. Take $0<r\le\lambda_0=\|K\|$ (a Rayleigh quotient suffices), and bounds $Kv\le Lrv$ and $\mathrm{Tr}(K^2)\le Xr^2$. Define the stochastic density $p(x,y)=K(x,y)v(y)/(Kv)(x)$. On ordered pairs use
$$
 a=p(x,y)p(x',y'),\quad b=p(x,y')p(x',y),\quad
 P=(a+b)/2,\quad Q=|a-b|/2,\quad
 E=1-Q1=\int\min(a,b)\,dy\,dy'.
$$
Find a bounded measurable $g$ with $0<c\le g\le1$ and $g\le E+Pg/2$. Set $\rho=L^2(3-2c)/(3-c)$. Then for every integer $m\ge2$,
$$
 \lambda_1/\lambda_0\le\rho,\qquad
 h_m=\log\frac{(\mathrm{Tr}\,K^m)^2}{\mathrm{Tr}\,K^{2m}}
 \le 2(X-1)\rho^{m-2}.
$$
Eigenvalues count multiplicity. A missing second eigenvalue is zero. For a finite certificate start at $g_0=0$ and use $g_{j+1}=\min(1,E+Pg_j/2)$. The iterates increase and each is admissible if its infimum is positive. A certified lower function for $E$ can be used in this recursion.

## Why it works

**CHECKED.** The function $w=3-g$ is bounded away from zero. Since $(P-Q)g\le E$,
$$Qw\le3-2E-Pg\le3-2g\le\frac{3-2c}{3-c}\,w.$$
For orthonormal top eigenfunctions form their antisymmetric product $F(x,x')$ divided by $v(x)v(x')$. It is nonzero and bounded for nonzero eigenvalues. Swapping $y,y'$ negates $F$, so applying $K\otimes K$ and taking absolute values bounds $\lambda_0\lambda_1 |F|$ by $(Lr)^2 Q|F|$. Divide by $w$ and take the supremum. Finally
$\sum_{i\ge1}(\lambda_i/\lambda_0)^m\le(X-1)\rho^{m-2}$.
Discarding every term but the top in the denominator of $h_m$ and using $\log(1+t)\le t$ proves the claim. The second moment pays for multiplicity. For an alternative that allows exceptional pairs, see [pair-excess](pair-excess.md).

**CHECKED example.** Take the four-state symmetric path matrix with off-diagonal neighbor entries $1/4$, zero for other distinct entries and diagonal chosen for row sum one. With uniform measure take its density to be four times the matrix. It is positive semidefinite by diagonal dominance. Use $v=r=L=1$. Then $X=2$ and $E(0,3)=0$, but $g_2$ has minimum $3/128$ at $(0,3)$. Indeed the two walkers give expected next overlap $12/256$ there. A proposed floor of $1/16$ failed. The weaker floor gives $\rho=126/127$. See [Lean source](../work/Checks.lean) and [successful log](../work/lean-2.log). The Lean comparisons use integers after clearing denominators. The kernel and real logarithm arguments are by hand.

## Limits

**CHECKED.** A block diagonal stochastic kernel with two closed classes has $g_j=0$ on cross pairs. Even a good average can hide such pairs. Absolute values discard determinant cancellations. Conversely a small true defect does not guarantee the criterion. The library's slab-switch-product uses a loop average. This test uses a pointwise potential for a stochastic kernel and requires separate short-time control.

## Tried on

- Yang–Mills (2026-12-28). **ARGUED, open.** At the same coupling let $D=mu$ and take $K=T^u$ on each spatial rectangle with $i=0,1,2,3$ doubled sides and $3-i$ original sides. Require the trace representation of the Wilson boxes. The full defect is $8h_m^{(0)}+4h_m^{(1)}+2h_m^{(2)}+h_m^{(3)}$ by telescoping. With $L=1,X\le2,c\ge1/2,m=38$, or $L=1,X\le2,c\ge3/128,m=1024$, each term before weighting is at most $1/1500$. The resulting $1/100$ is a sufficient budget. $L=1$ generally needs the exact ground state. For a trial vector test $L^2(3-2c)<3-c$ first. Then test $X$ on the actual short circle. Reject any cutoff-dependent divergence or loss of exchange on separated winding sectors. These are new hypotheses, with no proof for isotropic Wilson data. The operator implication also holds for abelian models.
