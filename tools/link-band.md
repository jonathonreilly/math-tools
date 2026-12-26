---
name: A one-link Fourier obstruction to slab compression
does: Uses a plaquette expectation to bound the relative squared mass in a thin band of link modes, uniformly over large Wilson boxes.
use_when: A proposed small set of boundary channels restricts even one unsmoothed spatial link.
kind: bound
field: Lattice gauge theory
status: proved
checked: Codex hand derivation. Lean 4.37.1 checked the scalar inequalities from the displayed moment and entropy premises
source: https://hexagonmath.org/2612.08089v1 §§2–3 motivate the reflection test only. This is a separate derivation testing singlet-products.md, absent from the paper
found: 2026-12-26
---

## Statement

**CHECKED · Derived here.** Take the periodic four-dimensional SU(2) lattice, all integer lengths at least three, one even time length $D$, volume $V$ in sites and longest length $L$. Use independent Haar probability on the oriented positive links, one factor $e^{-\beta s(U_p)}$ per geometric plaquette with $s(g)=1-\operatorname{tr}(g)/2$, $\beta\ge1$. In spatial link coordinates use the symmetric transfer $T$ defined below and $H=T^{D/2}$.

At one end fix one spatial link $e$. Conditional on all other spatial links there, let $P$ be a measurable family of orthogonal projections in $L^2(SU(2))$ in the variable $U_e$. Require for every vector in each range that $\|v\|_\infty^2\le M^3\|v\|_2^2$, essentially everywhere, for one $M\ge1$. Then
$$p=\frac{\|PH\|_{HS}^2}{\|H\|_{HS}^2}
\ \le\ \frac{4M^2}{\beta}\left(63+12\frac{\log\beta}{L}\right).$$
If $L\ge\log\beta$, this is at most $300M^2/\beta$. For integer $M$ one may take all link representations of dimensions at most $M$, or any subspace thereof. In particular if $324M^2\le\beta$ then **no** operator with output in these modes can have relative Hilbert–Schmidt error at most $1/400$. For a raw fundamental link the exclusion applies at $\beta\ge1296$ on those boxes.

## Why it works

**CHECKED · From a face to a Fourier bound.** Split the spatial action equally between adjacent time steps. For endpoint fields $u,v$ set
$$T(u,v)=e^{-\beta(S_{\rm sp}(u)+S_{\rm sp}(v))/2}
   \int e^{-\beta S_{\rm between}(u,v,w)}\,dw,$$
where $S_{\rm sp}$ sums spatial plaquette actions, $S_{\rm between}$ sums the time plaquettes across that step and $w$ lists its temporal links. Inverting the temporal links makes $T$ symmetric. Gluing two halves gives $\|H\|_{HS}^2=Z$ and $|H(u,v)|^2/Z$ has the correct marginal at $u$. Take a spatial plaquette through $e$. At fixed other links its holonomy is a translate of $U_e$ or its inverse.

Use $r=\|g-I\|_{\rm op}=2\sin(\theta/2)$ for eigenangles $\pm\theta$, $0\le\theta\le\pi$. Then $s=r^2/2$ and normalized Haar has radial density $(2/\pi)r^2\sqrt{1-r^2/4}$ on $[0,2]$ by the unit three-sphere parametrization. For any unit range vector $v$,
$$\int |v|^2/s\ \le\ M^3(4/\pi)\int_0^{1/M}dr+2M^2\le4M^2.$$
The two terms use a supremum on the small ball and total mass outside. For the full band the projection diagonal is constant by translation invariance, equal to its dimension $\sum_{j=1}^M j^2\le M^3$ by matrix coefficient orthogonality. Evaluation Cauchy–Schwarz gives the required range bound.

Apply this to $PH$ fibre by fibre with $H$ normalized to norm one. Write $b=\int s|H|^2$ and $c=\int |PH|^2/s\le4M^2 p$. The integrated square of $t\sqrt{s}H-PH/\sqrt{s}$ is $t^2b-2tp+c\ge0$. At $t=4M^2$ this gives $p\le4M^2b$. The zero set of $s$ has Haar measure zero.

**CHECKED · Uniform action estimate.** Write $S$ for the full action, $a=V^{-1}\log Z(\beta)$, $a'=V^{-1}\log Z(\beta/2)$ and $\ell=\log\beta$. Translation invariance gives $Vb\le\mathbb E_\beta S$. Apply Jensen to $\mathbb E_\beta e^{\beta S/2}=Z(\beta/2)/Z(\beta)$ to get $\beta b\le2(a'-a)$.

For the lower bound fix a spanning tree to identity. Conditional on the tree links, the gauge change along the tree is by fixed endpoint multipliers on all other links, preserving their independent Haar laws. There are $3V+1$ free links. Restrict each to $r\le1/(4\sqrt\beta)$. The radial density on $[0,1]$ gives ball mass at least $\delta^3/8$ at radius $\delta\le1$, hence at least $\beta^{-3/2}/512$ here. Each plaquette has $r\le1/\sqrt\beta$ by the triangle inequality for unitary products. The $6V$ plaquettes cost at most $3V$ in the exponent. Thus
$$a\ge -3-(3+1/V)(\log512+3\ell/2)
   \ge-28.2-4.5\ell-1.5\ell/V.$$

For the upper bound take the direction of length $L$ and drop all plaquettes except the three transverse families joining layers $k,k+1$ for $0\le k<L-1$. Condition on the longitudinal links and integrate the transverse links starting at the final layer. Each such link occurs in exactly one remaining plaquette at its elimination. Each integral is at most
$$\frac2\pi\int_0^\infty r^2e^{-\beta r^2/4}\,dr
   =\frac4{\sqrt\pi}\beta^{-3/2}\le3\beta^{-3/2}.$$
There are $3V(1-1/L)$ integrations, so $a'\le3.3-4.5\ell+4.5\ell/L$. Here $\log 2<0.7,\log 3<1.1$ follow from the positive exponential series. Subtraction and $V\ge L$ give the claim. For an approximation with range in $P$, its residual has relative squared norm at least $1-p$. At $324M^2\le\beta$ and $L\ge\ell$ this is at least $1-300/324>1/160000$.

## Limits

**CHECKED · Independent check of the scale.** Normalize $H$ and split at $r=\delta\le2$. On the ball the norm of the projected part is at most $\sqrt{2M^3\delta^3/(3\pi)}$ by the cap volume and the range evaluation bound applied to the adjoint. Off the ball the norm before projection is at most $\sqrt{2b}/\delta$ by Markov. For $L\ge\log\beta$ set $\delta=(\beta M^3)^{-1/5}$. Both terms vanish if $M^2/\beta\to0$. This verifies the scale by a different estimate, using the same mean-action input.

**CHECKED · Scope.** This obstructs a raw Fourier cutoff, even if the other boundary links are unrestricted. A low-dimensional space of functions concentrated on shrinking plaquette neighbourhoods can have large evaluation norm and evade the test. No inference about purity follows solely from this delocalization. A normalized constant on a shrinking ball gives a rank-one kernel with vanishing mass in every fixed band. The argument uses the SU(2) radial law. A small-ball variant would also obstruct fixed bands in other groups.

[Lean source](../work/2026-12-26/b11/Compression.lean), axioms and kernel replay cover the scalar entropy combination, near/far sum, integrated-square implication and final exclusion. Haar measure, calculus, link integration and Hilbert space arguments above are by hand.

## Tried on

- **Yang–Mills (2026-12-26), worked as a falsifier.** The [four-spin test](singlet-products.md) fails for any realization carried wholly by a fundamental matrix coefficient on even one raw boundary link, once $\beta\ge1296$ and $L\ge\log\beta$. Before proposing a dressed realization, estimate its conditional evaluation norm. The same exclusion applies when its cube root in the squared-norm convention above is at most $\sqrt{\beta}/18$. The full pressure bound remains open.
