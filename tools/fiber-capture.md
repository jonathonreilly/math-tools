---
name: Excluding extra spectral branches by local capture and Gram rank
does: Bounds the momentum volume carrying excess spectral multiplicity by a finite Gram error and an integrated trace defect.
use_when: Operators live on changing spaces and a new low-energy state could have vanishing overlap with any individual probe.
kind: decay-and-gaps
field: Constructive field theory
status: proved
checked: Codex verified the rank inequality and probability-table estimate by hand. The Ising localization and particle inputs were not rebuilt.
source: https://doi.org/10.5281/zenodo.25649128 §§5–6, especially Lemma 6.1 and Proposition 6.2, pp. 9–11
found: 2026-12-26
---

## Statement

**PROVED** for a simple limiting shell in the paper. **CHECKED** quantitative form. Let \(D\) have finite positive momentum measure. On measurable Hilbert fibers indexed by \(p\in D\), suppose that for every small \(u>0\) a positive form \(T_u\) dominates \(cI\) on a spectral subspace \(E_u(p)\), \(c>0\) uniform. For each tolerance choose a fixed finite family of columns \(V_u(p)\), a positive trace-class remainder \(Q_u(p)\) and a constant \(C\) such that
\[
 T_u\le C V_u V_u^*+Q_u,\qquad
 \int_D\operatorname{tr} Q_u\le\epsilon,\quad
 G_u=V_u^* V_u\to G_0\text{ in }L^1,\quad
 \operatorname{rank}G_0\le r\ \text{a.e.}
\]
The matrix norm in \(L^1\) can be operator norm. Then
\[
 c\,|\{p:\dim E_u(p)>r\}|
 \le C\int_D\|G_u-G_0\|+\epsilon.
\]
If \(\epsilon\) is arbitrarily small, this excludes excess branches that would occupy a fixed positive volume along a sequence \(u\to0\).

## Why it works

**CHECKED.** On the excess set choose a unit vector in the subspace orthogonal to the first \(r\) left singular directions. Its quadratic form is at most \(C\lambda_{r+1}(G_u)+\operatorname{tr} Q_u\). Bound the eigenvalue by the norm difference, taking absent eigenvalues to be zero, then integrate. No identification of state spaces at distinct parameters is needed.

**PROVED** construction in §6. Smooth a local projection by \(K=e^{-2H}E_B\), approximate its range by finitely many readouts with projection \(\Pi\), then apply a bounded energy filter \(f(H)\). Splitting at \(\Pi\) costs a factor two in the square. Translation averaging sends the squared remainder to an integrated trace at most \(2\|f\|_\infty^2\|(1-\Pi)K\|_{\rm HS}^2\) by Plancherel. A readout Gram matrix above \(I/2\) before filtering gives \(C=4\). The paper obtains convergence after filtering by approximating the squared cutoff by polynomials in \(e^{-H}\) vanishing at 0 and 1 and using integrable connected correlations.

**CHECKED.** The finite-rank defect transfers by \(\|(1-\Pi)K\|_{\rm HS}^2=\|K\|_{\rm HS}^2-\operatorname{tr}((W^*W)^{-1}W^*KK^*W)\) for independent readout columns \(W\). For joint and product tables \(a,b\), the summand \(a^2/b\) (zero at the origin) is Lipschitz on \(|a|\le Mb\) with constants \(2M,M^2\) by differentiation along segments. Thus local total variation suffices without a smallest-cell probability. Truncation of a conditioning row still needs a separate estimate.

## Limits

**CITED** in the application are substantial particle and locality results. The paper already has a positive starting mass and a capture estimate below the two-particle threshold. Rank convergence alone misses an orthogonal direct summand. An exceptional momentum set shrinking to zero is also invisible without a dispersion or multiplicity argument.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), open.** For transport from scalar probes to the full phase, first try to dominate the entire low-energy projector by translates of smoothed local gauge-invariant fields, including nonscalar channels. The quickest failure is an extra orthogonal sector with identical scalar data. Even with capture, the row-gap bound used for Fourier domination would be circular if it were the sought gap. Test integrable spatial control independently. This tests the S3 bridge. The S1a pressure still needs its own estimate.
- **ARGUED · Isolation of the lightest glueball (2026-12-26), untested.** A stable branch with known multiplicity could be followed across regulators if all competitors occupy a common momentum ball.
