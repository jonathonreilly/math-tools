---
name: Triangular inversion by tracing over critical nodes
does: Recover a finite list of source polynomials from unordered complex collision times by successive quadratics.
use_when: A discriminant is observable but neither the colliding roots nor their positions are labeled.
kind: algebraic
field: Inverse problems for polynomial heat flow
status: proved
checked: Codex checked the monomial balance argument, cubic normalization and branch count.
source: Hexagon 2612.05909v1 [Theorems 3.1 and 3.3, Lemma 3.2, equations (14)–(22)](https://hexagonmath.org/pdf/2612.05909v1#page=10)
found: 2026-12-22
---

## Statement

PROVED. Let $N\ge3$, $M=\binom N2$, $P(z)=z^N+\sum_{j=2}^N b_j z^{N-j}$ over $\mathbb C$. Divide $\mathrm{Disc}_z(e^{t\partial_z^2/2}P)$ by its leading coefficient to get $t^M+\sum_{r=1}^M c_rt^{M-r}$. Then $b_2=c_1$. Form $Q=e^{-(b_2/M)\partial_z^2/2}P=z^N+\sum_{j=3}^N w_jz^{N-j}$. The normalized record for $Q$ is the original at $t-b_2/M$. Its first two coefficients vanish. For $3\le j\le N$ its coefficient at index $j$ is
$$\frac{(-1)^{j+1}j}{2(N)_j}w_j^2+L_j(w_{<j})w_j+H_j(w_{<j}),$$
where $(N)_j=N!/(N-j)!$. Compute $H_j$ by taking this discriminant coefficient with $w_{\ge j}=0$ and $L_j$ by half the difference at $w_j=\pm1$ with higher terms zero. Solve in order, test all remaining coefficients, undo the heat shift. At most $2^{N-2}$ candidates and $2^{N-3}$ orbits under $P(z)\mapsto(-1)^NP(-z)$ remain.

## Why it works

At time one put $K_m=e^{\partial_z^2/2}z^m$, $n=N-1$. Evaluate critical values at perturbations of the zeros of $K_n$. CITED finite dual Hermite orthogonality gives an equal-weight trace there for $R_0=1,R_1=z,R_{\ell+1}=zR_\ell+(n-\ell)R_{\ell-1}$. In the logarithmic derivative with respect to $w_j$, critical-point velocities drop out. The $k$th Taylor term contributes a multiple of $R_{j+k-2}$ against a polynomial of degree at most $s-k$ for other weight $s$ and $k\ge1$, or $s-2$ for $k=0,s>0$. If $s<j$ the trace vanishes, also for the constant term. Indices $\ge n$ vanish at the nodes.

CHECKED. Products preserve the condition that no one index exceeds the sum of the rest. Total weight $2r$ thus excludes variables beyond $r$. For $N=3$ the slice discriminant is $-108t^3-27w_3^2$, giving $1/4$ as required. The first quadratic pairs opposite nonzero $w_3$ values under reflection. At zero the first step already has just one solution.

## Limits

All complex times with multiplicities are needed. No uniform conditioning follows at a double quadratic root. I did not audit the separate calibration fibers in Appendix B or the sharp inverse moduli.

## Tried on

- **Yang–Mills (2026-12-22)** ARGUED, no direct use. A transfer trace lacks the finite critical-node orthogonality and weighted polynomial dependence on heat time.
