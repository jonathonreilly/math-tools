---
name: Lower bounding a bare overlap by posterior drift
does: Forces a nonzero initial local response from endpoint covariance that a Gaussian observation nearly screens.
use_when: The noisy separator is effective but the eigenfunction might have negligible overlap with every observed coordinate.
kind: comparison
field: Statistical mechanics and filtering
status: proved
checked: Codex checked the innovation proof and found a two-character sign obstruction on a finite SU(2) lattice. The screening rate was not checked.
source: https://doi.org/10.5281/zenodo.25646310 §4.1, (4.2)–(4.5), pp. 5–6, and https://doi.org/10.5281/zenodo.25646303 §§6–8 for the related slab method
found: 2026-12-27
---

## Statement

**PROVED** (finite scalar step, unscaled normalization). Let bounded real \(F,G,X_1,\ldots,X_n\) be observed through \(dY_i=X_i\,dt+dB_i\) up to \(T>0\), with independent standard Brownian motions independent of the variables. Write \(C_t\) for covariance conditional on the record. Assume almost surely \(C_t(F,X_j)\ge0\), \(C_t(X_i,X_j)\ge0\) and \(|C_t(G,X_i)|\le M\) throughout. If \(\mathbb E C_T(F,G)\le\epsilon<\operatorname{Cov}(F,G)\), then for \(M>0\)
\[
\max_i\operatorname{Cov}(F,X_i)\ge
\frac{\operatorname{Cov}(F,G)-\epsilon}{nTM}.
\]
For different noise scales absorb the amplitudes into the \(X_i\)'s.

## Why it works

**CHECKED** The conditional likelihood is proportional to \(\exp(X\cdot Y_t-t|X|^2/2)\). The posterior mean of any bounded \(U\) is a martingale with innovation coefficients \(C_t(U,X_j)\), by differentiating this likelihood. Consequently \(C_t(F,X_i)\) has drift \(-\sum_j C_t(F,X_j)C_t(X_i,X_j)\). Its expected value cannot grow. Taking the bracket of the means of \(F,G\) gives
\(\operatorname{Cov}(F,G)-\mathbb E C_T(F,G)=\int_0^T\sum_i\mathbb E[C_t(F,X_i)C_t(G,X_i)]dt\).
Bound the second response and use the drift on the first. The source tracks the normalization of every response to avoid paying a power of the mesh.

## Limits

**PROVED** In the Ising application the spins square to one, so the likelihood adds fields and preserves ferromagnetic association. A general observation can destroy this property. **CITED** Earlier mixing estimates enter the slab screening proof. I did not check the continuum reconstruction or the full multiplicity conclusion.

## Tried on

- **CHECKED** Yang–Mills (2026-12-27), failed for simultaneous observations of the fundamental and adjoint plaquette characters. On a finite periodic SU(2) lattice with distinct links around a plaquette, \(x=\operatorname{tr}(U_p)/2\) has full support on \([-1,1]\) by Haar support and strict positivity of the Wilson density. Observe \(x,4x^2-1\) at time \(t>0\). Fix the second reading and absorb its tilt and the quadratic likelihood term into a positive full-support measure \(\nu\). For first reading \(s\), the posterior is proportional to \(e^{sx}d\nu(x)\). Twice the covariance times the squared normalizer equals
  \[
  4\iint (x-y)^2(x+y)e^{s(x+y)}\,d\nu(x)d\nu(y).
  \]
  For \(s\to-\infty\) the positive part is bounded, while two disjoint intervals strictly inside \((-1,0)\) force the negative part to diverge in magnitude. Large positive \(s\) reverses the sign. By continuity and full support of the Gaussian record, both signs have positive probability. A fixed sign convention cannot repair the almost-sure premise. This leaves other observation systems and estimates tolerating rare bad records open.
- Yang-Mills mass gap (2026-12-29), row 2746, gpt-6.3-astra max, three sessions, author only, not checked. No sign for single entries and no sharp row bound is available after conditioning on the walls. [Write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-gln-method.md).
