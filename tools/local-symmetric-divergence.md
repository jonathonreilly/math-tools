---
name: Support-preserving symmetric divergence repair with moments
does: Construct a symmetric stress inside the source ball after isolating total force and torque.
use_when: A local correction must preserve support and the finite-dimensional conservation defects must remain explicit.
kind: construction
field: General relativity and elliptic estimates
status: proved
checked: Codex checked the segment moments, skew cancellation, sign and scaling.
source: https://hexagonmath.org/2612.08236v1 §3.2, compact divergence inverses and equations B1–B2 in source
found: 2026-12-26
---

## Statement

PROVED. Let $b\ge1$ real, $s\ge2$ integral, $b/64\le r\le b/12$, and let $\kappa$ be a fixed smooth radial unit-mass bump rescaled by $b$ and supported inside radius $b/64$ in $\mathbb R^3$. For $F\in H^s(\mathbb R^3;\mathbb R^3)$ supported in the closed radius-$r$ ball around zero, a linear orthogonally equivariant symmetric tensor $T\in H^{s+1}$ supported there satisfies
$$\partial_j T^{jl}=F^l-\kappa\int F^l+
\tfrac12(\partial_j\kappa)\int(x^j F^l-x^l F^j).$$
Sum repeated indices. For $|f|_{s,b}^2=\sum_{|\alpha|\le s} b^{2|\alpha|}\|\partial^\alpha f\|_2^2$,
$|T|_{s,b}+b|\nabla T|_{s,b}\le C_s b|F|_{s,b}$ with bump-dependent constants.

## Why it works

CHECKED. Let $B[f]$ average the segment current $(z-y)\int_0^1\delta_{y+t(z-y)}dt$ against $f(y)\kappa(z)$. Then $\operatorname{div}B[f]=f-\kappa\int f$ and $\int B[f]=-\int yf(y)dy$. This is the CITED Bogovskiĭ construction. Put
$$q^{jl}=B[F^l]^j,\quad a=(q-q^\top)/2,\quad U^{kjl}=B[-2a^{jl}]^k,\quad
\psi^{kjl}=(U^{kjl}-U^{jkl}-U^{lkj})/2.$$
Skewness of $U$ in the last two slots makes $\psi$ skew in the first two, with $\psi^{kjl}-\psi^{klj}=U^{kjl}$. Thus $q^{jl}+\partial_k\psi^{kjl}$ has unchanged divergence and skew part $\kappa\int a^{jl}$. Subtract this term to get $T$. The moment formula gives the displayed sign. All segments stay in the ball.

## Limits

PROVED. The scalar bound comes from splitting the segment at its midpoint, applying a radial Fourier estimate on the singular half and commuting derivatives onto source and bump. Applying it twice and spending one derivative gives the tensor scaling. I checked the scaling and algebra, without reconstructing all Sobolev estimates.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED — no direct use for the pressure defect. In a local stress construction test the covariant double divergence first. The skew correction gains a curvature commutator that would need its own estimate.
