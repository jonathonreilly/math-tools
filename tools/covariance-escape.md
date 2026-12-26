---
name: Tightness of covariance energy at critical branching
does: Combines a whole-site information bound at small times with leaf-uniform attenuation later to pass a finite martingale energy identity to infinite volume.
use_when: Coefficientwise convergence of a noise expansion permits energy to move out to an increasing number of distant coordinates.
kind: local-to-global
field: Filtering and probability on trees
status: proved
checked: CHECKED by Codex by deriving a quantitative radius bound and tracing which terminal observation can be integrated first. The infinite innovation representation beyond this energy identity was not independently verified.
source: https://github.com/openai/math/blob/25d68c071b/preprints/The-sharp-factor-of-IID-threshold-for-the-free-Ising-model-on-regular-trees-September-26-2026/article.pdf §4, finite posterior energy and control of the spatial tail, with §3, critical information
found: 2026-12-22
---

## Statement

**PROVED.** On a \(d=b+1\) regular tree with \(b\ge2\), start a fair root sign and broadcast by independent sign multipliers of mean \(0<\theta\le b^{-1/2}\). At each vertex \(w\) observe \(X_w(t)=t\sigma_w+B_w(t)\) with independent standard Brownian motions independent of the signs. For ball \(D_R\) of radius \(R\) around \(v\), let \(m_v^R(s)\) and \(C_{vu}^R(s)\) be the posterior mean of \(\sigma_v\) and covariance of \(\sigma_v,\sigma_u\) given the observations in the ball through time \(s\). Set entries outside the ball to zero, and use \(R=\infty\) for all observations. Then for every \(T>0\)
\[
 \lim_{L\to\infty}\ \sup_{R\le\infty}
 E\int_0^T\sum_{d(v,u)>L}|C^R_{vu}(s)|^2\,ds=0,\qquad
 E|m_v^\infty(T)|^2=E\int_0^T\sum_u |C_{vu}^\infty(s)|^2\,ds .
\]
The finite rows converge in the corresponding space-time \(L^2(\ell^2)\) norm.

## Why it works

**PROVED.** Finite Gaussian Bayes differentiation gives the noise coefficient \(C^R_{vu}\) against the innovation \(dX_u-m_u^R\,ds\). The martingale isometry gives the finite identity. On a path from \(v\) to \(u\) of length \(r\), differentiate the posterior mean at \(v\) with respect to \(X_u(s)\). Each edge contributes \(\theta a(z)\) with
\(a(z)=(1-\tanh^2z)/(1-\theta^2\tanh^2z)\), \(z\) the inverse hyperbolic tangent of the cavity posterior mean on the forward component. The root factor is at most one. Subcriticality gives a summable shell bound \((d/b)(b\theta^2)^r\).

At equality, early energy through \(0<\epsilon\le\min(1,T)\) in any ball is at most \(E|m_v^\infty(\epsilon)|^2\le C_b\sqrt\epsilon\), by conditional Jensen and [binary fusion](branch-information.md) with \(d\) child signals at the root. For \(s\ge\epsilon\) condition on the spins. Integrate terminal Brownian coordinates in path order starting next to \(v\). Each cavity field is its own Gaussian plus a shift independent of that coordinate. Later factors exclude it, even when the path ends at a leaf. A Gaussian of variance at least \(\epsilon\) puts at most half its mass in \([-\sqrt\epsilon/2,\sqrt\epsilon/2]\) for any shift. Since \(a(z)^2\le1-(1-\theta^2)\tanh^2 z\), each step costs a factor at most \(1-c_b\epsilon\). Summing the shells yields
\[
 C_b\sqrt\epsilon+(d/b)T\,\frac{\exp(-c_b\epsilon L)}{c_b\epsilon}.
\]
Extend this to the infinite row by first taking limits on finite annuli, then monotone convergence. Each coordinate converges by bounded conditional-expectation convergence. These two facts give full norm convergence and pass the identity without coupling the innovations in different balls.

**CHECKED · Rate from the proof.** For large \(L\), choose \(\epsilon=2\log L/(c_b L)\). The second term is \(O_b(T/(L\log L))\), the total \(O_{b,T}(\sqrt{\log L/L})\). This explicit optimization is my deduction.

## Limits

Uniformity at finite leaves is essential. An attenuation argument requiring an infinite side branch would not give it. A row with just one nonzero coefficient equal to 1 at distance \(R\) shows why coordinatewise convergence alone can lose the entire energy.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, open.** For a stochastic observation of a cut field seek a mesh-uniform early-time bound on the full energy of a smeared observable before estimating distant coefficients. First check for a contact term of nonvanishing integrated weight in a shrinking time interval. That would defeat this split. Wilson paths also lack the independent forward components used here.
- **Infinite-dimensional nonlinear filtering · ARGUED.** For other reconstruction thresholds test whether local Gaussian noise still enters triangularly along the dependency graph. A feedback loop in the later factors invalidates this proof.
