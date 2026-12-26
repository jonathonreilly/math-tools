---
name: Relative entropy corrected by a self-potential
does: Regularize local mass by dividing by an inverse-distance potential while keeping a convex information functional.
use_when: The entering state will be forgotten and a concentration correction must survive mixing.
kind: multiscale
field: Information theory
status: proved
checked: CHECKED here by joint convexity, a general kernel bound and the one-unit margin in the companion input. Streaming endpoint not audited.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Localization-costs-and-information-growth-for-exact-Gaussian-observations-September-27-2026/paper.pdf §12 A convex potential from inverse-distance kernels, convexity, reweighting and drift propositions
found: 2026-12-22
---

## Statement

PROVED · For sufficiently large \(d\), let \(\sigma\) be uniform on \(S^{d-1}\), \(k=\lfloor d/16\rfloor,\ p=2k,\ 2p<d-1\). For probabilities \(\nu=f\sigma,\ 0\le f\le H<\infty\), set
\[
 J_\nu(s)=\int\|s-u\|^{-p}d\nu(u),\qquad
 \Phi(\nu)=\int f\log(f/J_\nu)d\sigma,\qquad d\rho=d\nu/J_\nu .
\]
Then \(\Phi\) is convex under finite mixtures, \(\Phi(\nu)\ge D(\nu\|\sigma)/2-Cd\), \(\Phi(\sigma)\le p\log2\), and \(\rho(B(z,r))\le(2r)^p,\ \rho\le2^p H\sigma\). Logarithms are natural.

PROVED · Let \(S\sim\sigma\), let \(V,W\) take at most \(N\) values each, \(\log N\le d^2\), and let the standard Gaussian \(k\times d\) matrix \(A\) be independent of \((S,V)\). Generate \(W\) by any Borel kernel of \((V,A,AS)\). Then
\[
 \mathbb E\Phi(P_{S\mid W})\le \mathbb E\Phi(P_{S\mid V})+Cd
\]
for absolute \(C\).

## Why it works

CHECKED · In general use a positive measurable kernel \(K\ge c>0\) on a probability space with \(\sup_u\int K(s,u)^2d\sigma(s)\le M<\infty\). With \(J=K\nu\), joint convexity of \(x\log(x/y)\) gives the same mixture property. Jensen gives \(\int J^2d\sigma\le M\) and entropy duality applied to \(2\log J\) gives \(\Phi\ge(D-\log M)/2\). If \(K\ge b>0\) on \(E\times E\), then \(J(s)\ge b\nu(E)\) there and \(\rho(E)\le1/b\). Dyadic shells give \(M\le e^{Cd}\) for the spherical kernel.

PROVED · For the drift, append an independent \(k\)-row block to the actual rows. Bound incoming projected entropy by a Gaussian mixture over dyadic radii, retaining the radius maximizing mass divided by radius to power \(p\). This subtracts the incoming mean log potential. For the outgoing law use \(\rho\) as the comparison measure in data processing, canceling its normalization on both sides. This adds the outgoing mean log potential. Tilt only the actual rows at cost \(\log N/k\), then forget \(V\) by convexity.

CITED · The projection estimate is [proved in the companion](mixed-projections.md). Substituting \(m=r=q=k,\ell=2k\) leaves angular margin \(\ell-m-(q-1)=1\). The change of measure precedes the exact-label limit.

## Limits

The general kernel argument proves the static inequalities only. A kernel constant on the diagonal of each cell buys spread there at the cost of its squared integral. No drift follows for arbitrary row laws.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Worth testing for a slab posterior on a fixed physical set of invariant holonomies. Price pairs near a common conjugacy class, keeping the dependence on the relative axes. Test square integrability at central holonomies, where the orbit dimension drops, and on product refinements. A growing product cost or a surviving commuting sector blocks this route. Open for drift and for conversion to a trace estimate.
