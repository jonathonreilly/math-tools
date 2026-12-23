---
name: Bounded covariance excess on a three-slab bridge
does: Convert small average conditional covariance excess and a pressure bound into a forbidden interval of transfer eigenvalues.
use_when: Bounded marks matter and exceptional boundary conditions spoil a uniform mixing test.
kind: decay-and-gaps
field: Mathematical physics
status: conditional
checked: none
source: [Nazeeh Abdul-Hadi, three slabs, definitions and main theorem](https://github.com/nazeeh111/yang-mills-existence-mass-gap/blob/2b6a78ae7c14ed9453af5314aa8ee58ddef250be/paper/rotating-bridges.tex#L112-L241) [the projection argument](https://github.com/nazeeh111/yang-mills-existence-mass-gap/blob/2b6a78ae7c14ed9453af5314aa8ee58ddef250be/paper/rotating-bridges.tex#L646-L776) [displacement argument](https://github.com/nazeeh111/yang-mills-existence-mass-gap/blob/2b6a78ae7c14ed9453af5314aa8ee58ddef250be/paper/rotating-bridges.tex#L780-L1001) [2026-12-19 L51–83](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-19-astra63.md#L51-L83)
found: 2026-12-19
---

## Statement

Use periodic Wilson SU(2) cubes of physical side $P\in4\mathbb N$, mesh $a$, fixed $d\ge16$ with $d/a$ integral, the same running coupling on all comparison rectangles and positive time transfer $K=T^{d/a}$. Given endpoints $u,v$ at times $0,3d$, use interior density $K(u,x)K(x,y)K(y,v)/K^3(u,v)$. Fix $0<c<1/2$. Average the endpointwise supremum of $(|\operatorname{Cov}(f(x),g(y))|-c\sigma_f\sigma_g)_+$ over real $|f|,|g|\le1$ under the periodic endpoint law including return propagation, obtaining $\Delta$. Assume $\liminf_{P\to\infty}\limsup_{a\downarrow0}\Delta=0$ and finite iterated limsup of $p_a(r_a)-p_a(P)$ with $r_a\to1$, $p_a(s)=s^{-4}\log Z_a(s^4)$. Along successful subsequences any common limiting reflected correlations $C_l$ of uniformly bounded local marks in a fixed box strictly inside positive time translated by $ld$ obey $C_l=\int z^l\,d\nu$ for a positive measure supported on $[0,e^{-\alpha}]\cup\{1\}$, $\alpha=\operatorname{arcosh}(1/(2c))$.

## Why it works

After one parity of conditional redraws the remaining gradients feed two neighbors with coefficient $c$ and error $O_c(\|f\|_\infty\sqrt\Delta)$ on fixed intervals. In the regulator limits the even–odd–even spectral measure weighted by $1-\lambda$ stops at $4c^2$. Moving an interval intact preserves the derivative pairing until redraws reach its ends. Chebyshev filtering with $m=\lfloor(k-4)/2\rfloor$ costs $1/\cosh(2m\alpha)$, and the pressure estimate and convexity pass this to $C_k-C_{k+1}$.

## Limits

Remove regulators before increasing the polynomial degree. A point at one survives. Identification on a dense family, a simple vacuum and nonzero complement are needed for a physical gap $\alpha/d$.

## Tried on

- Yang–Mills mass gap (2026-12-19): Open. No Wilson estimate for $\Delta$. A slow binary return can rule this route out. The conclusion alone gives no small one-box trace defect.
