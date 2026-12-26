---
name: Balanced potential exchanges for Gaussian insertion
does: Small measure-preserving exchanges give a signed rank-one perturbation with controlled drift and nonvanishing Gaussian variance.
use_when: An exact resampling identity comes with conditionally Gaussian marks of environment-dependent variance.
kind: comparison
field: Disordered random matrices
status: proved
checked: CHECKED by Codex — recomputed drift cancellation, variance bounds and Taylor replacement cost. Did not validate removal of the outer spectral block.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Fixed-energy-universality-for-weak-Anderson-disorder-on-random-regular-graphs-October-5-2026/build/sections/06-resolvents.tex#L478-L518 §6, potential switch | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Fixed-energy-universality-for-weak-Anderson-disorder-on-random-regular-graphs-October-5-2026/build/sections/07-insertion.tex#L26-L145 §7, coefficients | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Fixed-energy-universality-for-weak-Anderson-disorder-on-random-regular-graphs-October-5-2026/build/sections/07-insertion.tex#L564-L617 §7, Gaussian replacement
found: 2026-12-22
---

## Statement

**PROVED, finite-dimensional part.** Take \(r\) independent identically distributed environments, each containing a uniform \(v\in[-w,w]\), \(w>0\), independent of the remaining data. Select an active event of fixed positive probability using only those remaining data. On it let \(a(v),c(v)\) be uniformly bounded Lipschitz functions of the potential with \(c\) uniformly positive. Exchange the halves of each equal interval of length \(2\ell=2w/N\) on active sites, leaving other sites fixed. For the increment \(D\) put \(\beta=cD/(1+aD)\) on active sites, zero otherwise. As \(\ell\to0,\ T=r\ell^2\to\infty\), with probability tending to one
\[
 \max|\beta_i|=O(\ell),\qquad s_1=\sum\beta_i=O(T),\quad s_2=\sum\beta_i^2\asymp T.
\]
Conditional on these data let \(g_i\) be independent standard \(m\)-dimensional Gaussian vectors. For any fixed symmetric base matrix \(A\) conditional on the data, replace \(A+\sum\beta_i g_i g_i^T\) by
\(A+s_1 I+\sqrt{s_2}W\), where \(W\) has independent centered Gaussian upper entries of variance one off diagonal and two on it. For a fixed bounded \(C^3\) test with bounded derivatives of real and imaginary resolvent traces at finitely many fixed upper-half-plane arguments, the expectation error is \(O(r\ell^3m^6)\).

## Why it works

**CHECKED.** Paired values have increments \(\ell,-\ell\). Their leading \(cD\) terms cancel to \(O(\ell^2)\) by Lipschitz control. The denominator correction costs the same. The variance of the sum is \(O(T)\) and the active fraction stays positive. Centering gives \(gg^T-I\), whose covariance is \(\delta_{ik}\delta_{jl}+\delta_{il}\delta_{jk}\) for entries \(ij,kl\). Replace one term at a time. The resolvent derivative of order \(j\le3\) in direction \(B\) costs \(C m\|B\|^j\), the test's third derivative costs \(C m^3\|B\|^3\), and each unscaled random direction has third norm moment \(O(m^3)\).

## Limits

**PROVED.** The potential permutation preserves the original ensemble unconditionally. The Gaussian replacement is conditional. Passing between a point process and a finite matrix requires separate discrepancy and Schur complement estimates. One needs \(r\ell^3m^6=o(1)\) to use this error alone.

## Tried on

- **ARGUED · SU(2) (2026-12-22), no direct use.** A conditional Haar-coordinate exchange could preserve a Gibbs law, but test the rank of its transfer perturbation first. A local multiplier acting on a continuum of spectator links generally gives many independent directions. No finite-rank, Gaussian-mark representation was found.
