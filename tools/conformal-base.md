---
name: Identifying a conformal measure by contraction and harmonicity
does: Recover the reference probability from its lattice transformation law without assuming a density or finite harmonic integral.
use_when: A lattice acts on a compact boundary with a transitive compact subgroup and a sequence concentrating the reference law.
kind: rigidity
field: Homogeneous dynamics
status: proved
checked: CHECKED by reader for cocycle orientation, Jensen without integrability and uniform kernel convergence. Arithmetic construction of the joint law and cited mixing were not audited.
source: §5 base projection https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Margulis-Platonov-conjecture-over-number-fields-September-23-2026/paper.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Margulis-Platonov-conjecture-over-number-fields-September-23-2026/build/sections/palettes.tex#L121-L278 | §5 conditional colors https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Margulis-Platonov-conjecture-over-number-fields-September-23-2026/paper.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Margulis-Platonov-conjecture-over-number-fields-September-23-2026/build/sections/palettes.tex#L299-L400
found: 2026-12-26
---

## Statement

PROVED · The following is the base identification used on finite products of local flag spaces. Let a second-countable locally compact group \(G\) act continuously on a compact metric space \(Y\), with compact transitive subgroup \(K\) and \(K\)-invariant probability \(m\). Suppose \(g_*m=\rho(g,\cdot)m\) with jointly continuous positive cocycle \(\rho(gh,y)=\rho(g,y)\rho(h,g^{-1}y)\). Suppose \((a_j)_*m\Rightarrow\delta_{x_0}\) for some sequence in \(G\), and \(\Gamma\backslash G\) has finite nonzero right-invariant volume for a lattice \(\Gamma\). Any probability \(\nu\) with \(\gamma_*\nu=\rho(\gamma,\cdot)\nu\) for all \(\gamma\in\Gamma\) equals \(m\).

## Why it works

CHECKED · Put \(f(g)=\int\rho(g,y)d\nu(y)\). The pushforward rule cancels the first cocycle factor so \(f(\gamma g)=f(g)\). Take a full-support probability \(\eta\) averaged on the left by \(K\). Compact transitivity gives \(\int\rho(h,z)d\eta(h)=1\) for each \(z\), hence \(f(g)=\int f(gh)d\eta(h)\). For \(q(t)=t/(1+t)\), strict concavity gives a nonnegative Jensen discrepancy. Its volume integral vanishes by right invariance since \(q\) is bounded. Equality and full support force \(f\equiv1\).

For \(b\) continuous average \(b(kx_0)\rho(ka_j,y)\) over Haar probability on \(K\). Under this density \(k^{-1}y\) has law \((a_j)_*m\), so compact equicontinuity makes the average converge uniformly to \(b(y)\). Integration against \(\nu\) gives \(\int b\,dm\) at every stage by \(f=1\).

PROVED · For a joint law on a base and a finite-alphabet configuration space with this same density depending only on the base, disintegration now gives equivariant conditional laws. The paper proves uniformity of the conditional colors using additional mixing and approximation before averaging translations. This prevents rare colors from disappearing.

## Limits

CHECKED · The base result alone cannot force uniform marks. With no contraction a trivial lattice in a compact transitive group permits arbitrary \(\nu\). A singular candidate is allowed, so replacing almost everywhere convergence under \(m\) by convergence under \(\nu\) would be unsafe.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, failed for the direct gauge action. Haar-preserving rotations never concentrate a non-atomic Haar law. Introducing a different action would require the actual Wilson cocycle and a finite-volume quotient.
