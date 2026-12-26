---
name: Cutoff inversion on free prefixes
does: Produce a regular cocycle tiny on the generators and nearly a point mass on one word.
use_when: A sum of many translates must hit a target with a small coefficient vector despite small singular values.
kind: construction
field: Free probability
status: proved
checked: Codex checked the prefix basis, leading moments and the two spectral errors by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-isomorphism-of-the-free-group-factors-September-23-2026/An-isomorphism-of-the-free-group-factors-September-23-2026.pdf §4, free prefixes through cutoff inversion
found: 2026-12-22
---

## Statement

PROVED. For the free group $F_n=\langle x_1,\ldots,x_n\rangle$, $n\ge3$, with left regular representation $\lambda$, and any $\eta>0$, there are a word $w$ and a real finitely supported $h\in\ell^2(F_n)$ with
\[
 \|h\|_2<\eta,\qquad \|D_w-\delta_e\|_2<\eta.
\]
Here $D_{uv}=D_u+\lambda(u)D_v$, $D_{x_1}=h$ and the other generator values vanish.

## Why it works

Put $a=x_1$, $b_j=x_2^jx_3x_2^{-j}$, $p_j=\prod_{k=1}^j(ab_k)$ and $p_0=e$. The $b_j$ freely generate by reducing powers of $x_2$ between distinct indices. Adjoining $a$, multiplying each $b_j$ by $a$ on the left and then taking successive prefixes are invertible basis changes. CHECKED. Recover $ab_j=p_{j-1}^{-1}p_j$. Thus $w=p_m a$ has derivative $Th$, $T=\sum_{j=0}^m\lambda(p_j)$, with free nonconstant summands.

At $\delta_e$ the law of $Q/m=TT^*/m$ tends to $\sqrt{(4-x)/x}\,dx/(2\pi)$ on $(0,4)$. In moment $r$, at most $r$ distinct nonzero indices survive reduction. Equality forces noncrossing pairings, all compatible by alternating parity. This gives the Catalan moments, the other patterns cost $O_r(m^{-1})$ after normalization. The limiting moments determine a compactly supported law.

Choose $d>0$ small then $m$ large so the mass below or at $d$ is $<\eta^2/8$ and $1/(dm)<\eta^2/16$. With $R=1_{(dm,\infty)}(Q)/Q$ (zero elsewhere), set $h_0=T^*R\delta_e$. CHECKED. $Th_0$ is the high spectral projection of the target and $RQR=R$, giving those two bounds for squared error and squared cost respectively. Real shifts give real coefficients. Truncate within $\eta/[4(m+1)]$ since $\|T\|\le m+1$.

## Limits

CHECKED finite-scale version. With cutoff $[dm,\infty)$ instead, before truncating $h_0$, its squared cost is at most $1/(dm)$ and the squared miss is exactly the spectral mass of $[0,d)$ for $Q/m$. For passage to a trace-preserving motion see [prefix-inverse](prefix-inverse.md).

Only a target-vector estimate. No uniform inverse, support or length bound results. The later passage to generating limits is outside this check.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, open as a diagnostic only. For transported Lie algebra insertions along several paths, measure the low singular mass of the normalized path sum on the actual seam source. A persistent component in its cokernel kills this method. Distinct lattice paths alone do not imply free moments.
