---
name: Amplitude recovery by a signed derivative and a two-size determinant
does: A preliminary exponent, an integrable relative tail and a determinant saving eliminate slowly varying normalization errors.
use_when: A derivative is a spatial integral and the local response and its normalization share a long transfer.
kind: multiscale
field: Poisson–Voronoi percolation
status: proved
checked: Codex, split radius, exponent and both integrations by hand, Wilson volume factor in Lean (volumeDifference)
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Pivotal-Amplitude-for-Voronoi-Percolation-from-Cardys-Formula-October-5-2026/voronoi-pivotal-amplitude.pdf §7 · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Pivotal-Amplitude-for-Voronoi-Percolation-from-Cardys-Formula-October-5-2026/build/sections/06-amplitude.tex#L350
found: 2026-12-22
---

## Statement

**PROVED** (analytic implication). Let \(f>0\) be \(C^1\) for large \(R\), \(f(R)=R^{-\lambda+o(1)},\ \lambda>0\). Assume \(Rf'(R)/2=\int_{\mathbb R^2} K_R(y)\,dy\) with integrable kernels. For \(m_0\le m\le R/100,\ R\le R'\le2R\), assume constants \(C,c,\xi,\nu>0\) independent of all three scales such that
\[
 \int_{|y|>m}|K_R(y)|\,dy\le C f(R)(m^{-\xi}+R^{-\xi}),
\qquad
 |K_R(y)f(R')-K_{R'}(y)f(R)|\le C[(m/R)^{2\lambda+\nu}+e^{-cm^2}]
\]
almost everywhere on \(|y|\le m\) for the second inequality. Then for \(\zeta=\nu/[4(2+2\lambda+\nu)]\) and \(\alpha=\min(\nu/2,\zeta\xi)\),
\[
 Rf'/f=-\lambda+O(R^{-\alpha}),\qquad R^\lambda f(R)=a(1+O(R^{-\alpha})),\quad 0<a<\infty.
\]

## Why it works

**CHECKED.** Set \(m=R^\zeta\). Divide the determinant by \(f(R)f(R')\) and use \(f(s)\ge s^{-\lambda-\nu/8}\). Including disk area the exponent is \(-\nu+\nu/4+\zeta(2+2\lambda+\nu)=-\nu/2\). The tails cost \(O(R^{-\zeta\xi})\). Thus \(Rf'/f\) has summable oscillation on every doubling interval. Its limit equals \(-\lambda\) by integrating against \(dR/R\) and using the preliminary exponent. Integrate the error once more to obtain convergence of the log amplitude with the same power rate.

**PROVED** in the paper conditional on **CITED** critical inputs. \(f\) is central color pivotality for a rectangle at intensity one. Varying Poisson intensity to \(t\) gives \(f(\sqrt t R)\), so \(K_R\) is the expected change after adding a fair point. Its signed mean is taken before its absolute value. The scalar critical hypothesis supplies no rate. The projected symmetry estimate handles the far field while antisymmetric transfer compares the near field.

## Limits

The absolute integral must be small relative to \(f(R)\). A pointwise \(o(1)\) or a bare four-arm exponent cannot ensure that. I did not verify the geometric estimates establishing these premises. The elementary implication and the application's conditional status are distinct.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** Differentiate the two-volume log ratio at identical bare coupling, retaining the signed plaquette difference. Test whether the integrated difference per plaquette is \(O(D^{-4})\) before summing. The variable here is coupling, and identifying a physical dilation with its derivative would require additional control. See coverage for the exact sign and normalization.
- **ARGUED · Lattice percolation arm amplitudes (2026-12-22), untested.** A deterministic lattice has no direct Poisson intensity derivative. First seek a discrete dilation difference with a signed insertion decomposition.
