---
name: Recover smooth limits by sampling and two finite cutoffs
does: Upgrade values on a thinning net to smooth decay and turn formal equivariance into a convergent approximation.
use_when: Exponential derivative losses are independent of one order that can still be increased.
kind: multiscale
field: Anosov flows and interpolation
status: proved
checked: CHECKED by Codex by deriving both order choices and constructing an oscillatory failure with order-dependent losses. The existence of recurrent samples and the geometric realization of the rectangles remain unaudited.
source: [Good disks and pulled-back parameter jets](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Entropy-equality-and-local-symmetry-in-negative-curvature-September-23-2026/build/sections/06-realization.tex#L388-L631) · [Finite truncations and actual maps](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Entropy-equality-and-local-symmetry-in-negative-curvature-September-23-2026/build/sections/06-realization.tex#L632-L781) · [Axis derivative estimates and propagation](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Entropy-equality-and-local-symmetry-in-negative-curvature-September-23-2026/build/sections/07-smoothness.tex#L265-L455)
found: 2026-12-22
---

## Statement

PROVED · Two implications in uniform finite-dimensional charts with fixed interior room, using successively smaller domains.

1. Fix $k$. Suppose smooth functions $G_{n,k}$ satisfy $\|G_{n,k}\|_{C^r}\le C_{r,k}e^{A_k n}$ for every fixed $r$. On a $C_k e^{-\delta_k n}$-net of the outer domain, $|G_{n,k}|\le C_k e^{-bkn}$ with $\delta_k,b>0$. For any $0<c<b$ and finite $j$, the interior $C^j$ norm is at most $C_{j,k,c}e^{-ckn}$.
2. On fixed nested domains let smooth approximants $p_{n,R}$ converge in value to the same $p$ with error at most $C_R e^{-\alpha_R n}$, $\alpha_R\to\infty$. Suppose $\|p_{n,R}\|_{C^r}\le C_{r,R}e^{B_r n}$, with $B_r\ge0$ independent of $R$. Then $p$ is smooth inside, with arbitrarily fast prescribed exponential convergence in each fixed $C^j$ for sufficiently large fixed $R$.

## Why it works

For 1 choose a polynomial interpolation stencil exact below degree $l$, scale it by $e^{-\delta_k n/2}$ and perturb its nodes to the net. The relative perturbation tends to zero, hence interpolation remains bounded. Taylor's error is $O(e^{(A_k-l\delta_k/2)n})$. Choose $l$ to beat $bk$. Then use interior interpolation with $r>j$ so $j(A_k+bk)/r<(b-c)k$. In the paper, transport over $\lfloor\epsilon n\rfloor$ steps of a bounded point per fixed disk creates such a net by contraction. Choose $\epsilon$ small enough that transport cost is dominated by contraction in the $k$ input factors.

For 2 interpolate **successive differences** with $r>j$. Choose $R$ after $r$ so $\alpha_R(1-j/r)-B_r j/r$ exceeds the desired rate. Sum the differences. A source of the value estimate is a degree $R$ truncation of an equivariant series with degree $k$ coefficients $O(e^{-ckn})$. After one smooth step every unmatched product has total degree at least $R+1$. Pushing forward at cost $e^{An}$ gives a summable error of rate $c(R+1)-A$ and any two sufficiently large cutoffs agree in the limit.

## Limits

For 1, differentiate a product of fixed-size jet matrices along contracted coordinates. If all derivatives of each composed factor are uniformly bounded, at most $j$ factors change and $O((1+n)^j)M^n$ is absorbed into $C_j(eM)^n$ for $M\ge1$. Using ambient derivatives of iterates can destroy this feature. CHECKED · $\sin(\pi 2^n x)$ vanishes on a $2^{-n}$-net but has norm one and derivative growth $2^{rn}$. For 2 it is independence from truncation order that matters. Neither part requires convergence of a formal power series.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED · A possible test for continuum observables uses a fixed block projection and derivative bounds along the projected variables. Measure whether increasing derivative order changes the exponential rate in refinement depth. An oscillating lattice mode like the example kills the upgrade. Fixed charts also give no dimension-uniform estimate by themselves.
- ARGUED · Smooth rigidity of hyperbolic actions with only measurable transverse jets is a candidate if recurrent sets meet each disk.
