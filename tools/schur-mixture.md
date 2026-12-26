---
name: A common Schur weight from simplex mixtures
does: Realize entropy weights on every subsystem as moments of one law per subsystem with exact complement symmetry.
use_when: Replica arguments need a positive tensor-power integral and different dimensions on opposite sides of a cut.
kind: construction
field: Quantum information and representation theory
status: proved
checked: Codex checked the determinant normalization, compression order and complementary action. Inverse marked-copy estimates not checked.
source: OpenAI math, [§6, integral representation](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-two-dimensional-area-law-from-a-global-spectral-gap-September-24-2026/build/sections/05-replicas.tex#L277-L414)
found: 2026-12-22
---

## Statement

**PROVED.** Take a finite tensor product of total dimension $d$ and $0<t<1/4$. For any subsystem $Q$ let $\pi_{Q,k}^{\lambda}$ project onto the permutation isotypic subspace of $Q^{\otimes k}$ indexed by partition $\lambda\vdash k$, with identity on spectators. Pad the parts by zeros to $d$. Set $c=d+(1+t)\binom d2$ and
$$
 W_{Q,k}=\sum_\lambda\pi_{Q,k}^{\lambda}
 \frac{\Gamma(c)}{\Gamma(c+tk)}
 \prod_{i=1}^d\frac{\Gamma(1+t(\lambda_i+d-i))}{\Gamma(1+t(d-i))}.
$$
This is positive definite, $W_{Q,0}=1$, and $W_{Q,k}=W_{Q^c,k}$ on the simultaneous symmetric subspace. There is a single probability law on positive definite $\tau$ on $Q$ with trace at most one for which $W_{Q,k}=E[(\tau^t)^{\otimes k}]$ for every $k$. For $k>0$ log weights are $-tkH(\lambda/k)+O_{d,t}(\log(k+2))$, with $H$ Shannon entropy in nats.

## Why it works

**PROVED · Construction.** In dimension $d$ draw $s$ on the probability simplex with density proportional to $\prod_{i<j}(s_i-s_j)(s_i^t-s_j^t)$, using the point mass for $d=1$. Let $\sigma$ have those eigenvalues and Haar eigenvectors. For an isometry $E_Q:\mathcal H_Q\to\mathbb C^d$, use $\tau=(E_Q^*\sigma^tE_Q)^{1/t}$.

**CHECKED.** Weyl's character formula cancels the second Vandermonde. With $l_i=\lambda_i+d-i$ the simplex integral leaves $d!\det[\Gamma(1+tl_i+d-j)]/\Gamma(c+tk)$. Factoring the row gammas leaves monic columns of degrees $d-j$, so the remaining Vandermonde cancels against the representation dimension after normalization at zero. Stirling gives the entropy estimate. Compression preserves each permutation exactly and min–max bounds the trace. On simultaneous symmetric vectors each permutation on one side equals its inverse on the other, and the central projector coefficients agree under inversion.

## Limits

**CITED** by the paper are the Muttalib–Borodin weight and Schur–Weyl theory. **CHECKED.** Using $d_Q$ in place of $d$ generally breaks complement equality. Constants are for fixed total dimension before $k\to\infty$. Normalizing $\tau$ to trace one changes the moments.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), no direct use.** Two replicas can express purity, but using the entropy asymptotic uniformly would require controlling the gamma remainder as the link Hilbert space grows. Inspect the one-row partition first.
- **ARGUED · Three-dimensional area law (2026-12-22), untested.** The integral and symmetry are dimension-independent identities in each finite instance. Check that the replica limit can precede every geometric limit.
