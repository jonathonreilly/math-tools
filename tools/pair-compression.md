---
name: Gaussian compression of shared pair densities
does: Approximate a distributed output density by a polynomial-link operator network independently of the private Schmidt ranks.
use_when: Gates have bounded lifetime incidence and normalized pair resources but hidden spaces may be huge.
kind: construction
field: Tensor networks
status: proved
checked: Codex checked cyclic effect elimination, the complex fourth moment, the weighted Schatten bound and column extraction. Network assembly not fully checked.
source: OpenAI math, [§5, pair effects and distributed compression](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Polynomial-PEPS-approximation-of-gapped-square-grid-ground-states-September-24-2026/build/sections/04-compression.tex), [§8, product column](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Polynomial-PEPS-approximation-of-gapped-square-grid-ground-states-September-24-2026/build/sections/07-assembly.tex#L65-L100)
found: 2026-12-22
---

## Statement

**PROVED.** For $L\ge2$, take polynomially many parties and linear contraction gates on finite-dimensional registers, starting with a product of private unit vectors. Each nonprivate gate involves at most $b$ parties and each party participates in at most $b$ such gates **over its lifetime**, with $b$ fixed. Each gate expands into polynomially many terms with polynomially bounded coefficients. A term composes private contractions, normalized shared pair kets or bras and transfers of polynomial-dimensional registers, with at most a fixed $r$ nonprivate resources per term. At the end keep a polynomial-dimensional physical output per party and trace out the rest locally. For every fixed $p>0$, the possibly subnormalized output density $\rho$ admits an operator tensor network $\sigma$ within $L^{-p}$ in trace norm. It has one node per party, bounded degree, polynomial link dimensions, and links only between co-participants. Polynomial bounds must be uniform. There is no bound required on private dimensions or pair Schmidt ranks.

If separately $\|\sigma-|\Omega\rangle\langle\Omega|\|_1\le\eta<1$ for a unit target, some product-basis column is nonzero and normalizes within $2\eta$ of it up to phase, preserving the link dimensions.

## Why it works

**CHECKED.** Replace a shared bra by adjoining $m-1$ copies of its ket and averaging cyclic permutations on both sides. The desired ket maps to $m$ copies. For orthogonal input the $m$ placements are orthogonal, giving operator error $m^{-1/2}$. Supply unused branches with the same ideal stacks. The per-gate cost is at most $r\sum|c_\xi|/\sqrt m$, with at most $m^r$ expansion overhead.

For a ket/bra source pair of Schmidt probabilities $\lambda,\mu$, sample $k$ independent product operators. In the respective Schmidt bases one side has entries $(\lambda_a\mu_c)^{1/4}g_{ac}$, the other their complex conjugates, with standard circular complex Gaussians. The average is unbiased. Centering removes one of the two fourth-moment pairings. The coefficient covariance is diagonal with variance $\sqrt{\lambda_a\lambda_b\mu_c\mu_d}/k$.

**PROVED.** Expand errors by corrected slot sets. For $s$ corrected slots expand only gates meeting their endpoints, at most $2bs$. All exact crossing sources give probability matrices $\tau,\tilde\tau$. Endpoint labels give product probabilities $p,\tilde p$. For fixed physical entries the two contractions on the affected side give an overlap contraction $O$. **CHECKED.** With $R=\operatorname{diag}(p)\otimes\tau$ and similarly $\tilde R$, Schatten Hölder with exponents $4,2,4$ removes the outer quarter powers of the crossing probabilities from the trace norm. Squaring the remaining Hilbert–Schmidt norm and averaging gives $k^{-s}\|\tilde R^{1/4}OR^{1/4}\|_2^2\le k^{-s}$. Thus $N$ slots cost at most $(1+Q/\sqrt k)^N-1$ in mean trace error for polynomial $Q$ per slot. Finally sum squared column errors and use $\|\cdot\|_2\le\|\cdot\|_1$ to find a column with relative error $\le\eta$ on a basis vector having nonzero overlap with $\Omega$. Divide by the ideal column norm and use the reverse triangle inequality to pay at most another $\eta$ when normalizing.

## Limits

**CHECKED.** Existence does not give efficient access to the good column or the input state. The sampled operator need not be positive. An absolute error can swamp a tiny postselection probability. A bounded number of parties per gate alone does not bound lifetime cost.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), untested.** Try a normalized half-transfer density. First check whether the physical output dimension and gate coefficient sums at each scale remain controlled. Compressing a normalized state alone loses the partition normalization. An error larger than the retained trace also defeats this use.
- **ARGUED · Polynomial tensor representations beyond square grids (2026-12-22), open.** Test whether a distribution protocol has bounded lifetime incidence and admits bounded-congestion routing.
