---
name: Critical projection moment with shared and fresh rows
does: Control a conditional density moment at the critical radial power by spending angular integrability only on shared rows.
use_when: Some measurements are reused across replicas and the rest can be averaged separately.
kind: bound
field: Geometric probability
status: proved
checked: CHECKED here by separating angular and radial exponents and the two growth regimes. No full endpoint audit.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Replacing-Gaussian-observations-in-memory-constrained-inference-September-27-2026/paper.pdf §3 mixed projection moment and actual-row tilt
found: 2026-12-22
---

## Statement

PROVED · Write \(n=d-1,\ \ell=m+r<n\) for integers \(m,r,q\ge1\) with \(r\ge q\). Suppose a finite positive Borel measure \(\rho\) on the unit sphere has \(\rho(B(z,t))\le\min(Bt^\ell,Dt^n)\) for all ambient centers and \(t>0\), \(B,D>0\). Stack independent standard Gaussian matrices \(X,Z\) of \(m,r\) rows and \(d\) columns to make \(G\). Define
\[
 p_\delta(G,y)=(2\delta)^{-\ell}\rho\{u:\|Gu-y\|_\infty\le\delta\}.
\]
For each fixed unit \(s\), every \(\delta>0\), and absolute \(C\),
\[
 \|\mathbb E_Z p_\delta(G,Gs)\|_{L^q(X)}
 \le e^{Cd}B(1+\log^+(D/B)).
\]
For \(\rho\ll\sigma\) (uniform sphere probability), the same holds for the exact projected density at \(\rho\)-almost every \(s\), using the limit along \(\delta=1/j\) where finite and existent and zero otherwise.

## Why it works

PROVED · Average \(Z\) first. Each difference \(v=u-s\) pays \(\|v\|^{-r}\). Expand in \(q\) points. Shared rows alone supply the Gram determinant to power \(-m/2\). At each reverse integration this introduces \({\rm dist}(v,V)^{-m}\) where the preceding span \(V\) has dimension \(h\le q-1\).

CHECKED · On \(\|v\|\asymp R\), distance at most \(\eta R\) costs at most \(C^d\min(BR^\ell\eta^{\ell-h},DR^n\eta^{n-h})\) in mass by a net of the span. Dyadic angular summation works even for \(r=q\), since \(\ell-h-m\ge1\). Radial shells then cost \(C^d\min(B,DR^{n-\ell})\). Only logarithmically many shells can pay full price. For exact labels differentiate in \(y\), push forward \(\rho\), then use Fubini and Fatou twice.

## Limits

Putting the \(q\)-th power inside the fresh average would expose all rows to angular degeneracy. With just the first growth bound the radial series need not converge. A biased shared-row law \(Q\) costs an extra \(D_{\rm KL}(Q\|\mathcal L(X))/q\) in the upper bound on the expected log of the fresh average, by entropy duality when finite.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No direct transfer. An auxiliary fresh replica average on a slab must be taken before powering. The common boundary is shared, so declaring its copies independent fails at the first conditional moment. The exponential dimension cost also remains. Untested beyond this obstruction.
