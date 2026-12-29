---
name: Purity from variance of heat scores at shared observations
does: Express the loss of squared row affinity as an integral of conditional score variances with an exact regression test.
use_when: Two transfer cuts form a positive joint density and a sum over all partly revealed prefixes costs too much.
kind: decay-and-gaps
field: Probability and transfer operators
status: claimed
checked: CHECKED by Codex by hand, with the finite weighted variance and regression identities kernel-checked in work/Checks.lean.
source: Local derivation here and in ../pressure.md §§1–3. Observation idea from https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-free-uniform-spanning-forest-is-a-factor-of-IID-September-25-2026/The-free-uniform-spanning-forest-is-a-factor-of-IID-September-25-2026.pdf §4 and shared-sample Gram idea from https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Exact-Fourier-certificates-for-complex-Hadamard-matrices-of-order-six-September-24-2026/Exact-Fourier-certificates-for-complex-Hadamard-matrices-of-order-six-September-24-2026.pdf §5. Neither paper states this result.
found: 2026-12-26
---

## Statement

CHECKED by hand. Let $m$ be a probability on a compact space $X$ and $p_x$ positive probability densities on a compact connected Riemannian manifold $Y$ without boundary with normalized volume $dy$. Assume the densities and their first two spatial derivatives are jointly continuous and the densities uniformly positive. Smooth only the second coordinate, $p_{s,x}=\exp(s\Delta)p_x$ with $\Delta=\operatorname{div}\nabla$. Define
$$
 F_s(x,x')=\int\sqrt{p_{s,x}p_{s,x'}}\,dy,\qquad
 R_s=\int F_s(x,x')^2\,dm(x)dm(x').
$$
At two points $y,z$ put
$$
 w_x=\sqrt{p_{s,x}(y)p_{s,x}(z)},\quad
 G=\int w_x\,dm(x),\quad d\pi_{y,z}=w_x\,dm(x)/G,\quad
 d\nu_s=G^2\,dy\,dz/R_s .
$$
Then $\nu_s$ is a probability. With $A_x(y)=\nabla_y\log p_{s,x}(y)$, variance denoting the trace of covariance,
$$
 (\log R_s)'=\mathbb E_{\nu_s}\operatorname{Var}_{\pi_{y,z}} A_x(y),\qquad
 -\log R_0=\int_0^\infty\mathbb E_{\nu_s}\operatorname{Var}_{\pi_{y,z}} A_x(y)\,ds .
$$
The integrand is the minimum of $\mathbb E_{\nu_s}\mathbb E_{\pi_{y,z}}|A_x(y)-b(y,z)|^2$ over square-integrable predictors. Its minimizer is $2\nabla_y\log G$. A predictor may depend on the two shared points and time. Giving it $x$ would void the bound.

## Why it works

For the two log densities $u,v$, differentiation and integration by parts give
$$
 F_s'=\int e^{(u+v)/2}\left(\frac{|\nabla u|^2+|\nabla v|^2}{2}
              -\frac{|\nabla u+\nabla v|^2}{4}\right)dy
      =\tfrac14\int e^{(u+v)/2}|\nabla u-\nabla v|^2dy .
$$
Use the other copy of $F_s$ at $z$ when differentiating the square. Fubini gives $R_s=\int G^2$ and
$$
 R_s'=\tfrac12\int G^2\,\mathbb E_{\pi\otimes\pi}|A_x(y)-A_{x'}(y)|^2\,dy\,dz .
$$
Both replicas see the **same** $y,z$. Expanding the square proves the variance identity. Orthogonal projection on functions of $y,z$ gives the regression statement. CITED compact heat convergence to the constant density gives $R_\infty=1$. All formulas concern a fixed finite system.

For a bound avoiding $R_s$ in the sampling weights, define $B_s=\int G\int w_x |A_x(y)-b(y,z)|^2\,dm(x)\,dy\,dz$. Then $R'_s\le B_s$. In particular $R_{s_1}-R_{s_0}\le\int_{s_0}^{s_1} B_s\,ds$. This version controls a difference of purities, with a separate conversion to logs.

## Limits

The weights are geometric means. Drawing $x$ from its original marginal or using independent $y,z$ from a one-point marginal generally changes the variance. A single-coordinate test cannot control the sum over the boundary. A rough upper bound on the uncentered second moment loses all rank-one cancellation. The kernel checks cover polynomial identities for arbitrary finite lists over commutative rings. They do not cover differentiation, integration or the application.

## Tried on

- Yang–Mills (2026-12-26). CHECKED the cut comparison and both ends of the time integral. Even sides give an identity. For odd sides the integral gives an upper bound. A separated-plaquette example defeats bounded-range predictors for general gauge-invariant laws. The centered Wilson variance on the intervening interval is open.
- Mixing of reversible chains (2026-12-26). ARGUED for a smooth positive time kernel $K$, use normalized joint density proportional to $K(x,y)^2$. Its $R_0$ equals $\operatorname{Tr}(K^4)/(\operatorname{Tr}K^2)^2$. A conserved label or many slowly resolving coordinates can force a large cost.
- Yang-Mills mass gap (2026-12-29), row 2746, gpt-6.3-astra max, three sessions, author only, not checked. The integrated squared score is positive and can contain the whole signal in the middle range of noise. No loss follows. [Write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-gln-method.md).
