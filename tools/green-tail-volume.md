---
name: Logarithmic Green tails to volume bounds
does: Propagates a weak endpoint estimate into a ball lower bound with its exact logarithmic power.
use_when: There is a global mean-zero inverse but no uniform local geometric starting radius.
kind: local-to-global
field: Kähler geometry
status: proved
checked: Codex checked the tail split, centered cutoff and dyadic subsolution by hand
source: https://arxiv.org/pdf/2612.37308 Lemma 2.2 and §3 pp. 5–9, especially (3.10)
found: 2026-12-29
---

## Statement

PROVED. On a connected compact Kähler manifold of complex dimension \(n\ge2\) with metric \(\omega\), put \(V=\int\omega^n,\ \mu=\omega^n/V\). Let \(G\) be the zero-mean Green kernel of \(-\Delta_\omega\) against \(\omega^n\). Suppose for every point \(x\) and \(t>0\),
\(\mu\{y:V|G(x,y)|>t\}\le L t^{-n/(n-1)}\log^a(e+t)\), with \(a,L>0\).
Then uniformly for \(0<R\le1\),
\[
\mu(B(x,R))\ge c R^{2n}\log^{-a(n-1)}(e/R).
\]
Constants may depend on the fixed background manifold, \(n,a,L\). The paper gets \(a=n/(n-1)\) under a uniform bound on \(\int\omega\wedge\omega_X^{n-1}\) and on \(\|d\mu/d\omega_X^n\|_{L^p(\omega_X^n)}\) for fixed \(p>1\).

## Why it works

PROVED. For a set of mass \(m\), solve with normalized density \(h/d\) relative to \(\mu\), where \(0<h\le1\) approximates the indicator and \(d=\int h\,d\mu\). The trace-determinant inequality for the potential difference gives \(\Delta v\ge n(h/d)^{1/n}-n\). Shift the Green kernel positive before using the logarithmic oscillation bound. This gives set integral \(O(m^{1/n}\log(e/m))\) and hence the stated special tail.

CHECKED. In the general tail split the layer integral at \(m^{-(n-1)/n}\log^{a(n-1)/n}(e/m)\). Its bound is \(C m^{1/n}\log^{a(n-1)/n}(e/m)\). Its reciprocal bounds from below the energy divided by squared mass on the set for mean-zero tests, by Green representation at a maximizer of the absolute minimizing eigenfunction (existence CITED). Centering \((R-d(x,\cdot))_+\) keeps at least \((1-m)^2\) of its local square integral, by Cauchy–Schwarz. For \(m=m(R)\le1/2\) this gives
\(R^2m(R/2)\le C m^{1+1/n}\log^{a(n-1)/n}(C'/m)\).
Take \(C'\) large for monotonicity. Substitute the claimed barrier on the right and divide by \(R^2\) times the barrier at half-radius. The ratio is at most \(C''c^{1/n}(1+|\log c|)^{a(n-1)/n}<1\) for small \(c\). At infinitesimal radii each smooth metric beats the barrier. Induct backwards.

## Limits

ARGUED. That last start uses \(a>0\). The auxiliary potential estimate and sharp examples were not checked independently. A volume bound alone gives no uniform spectral gap.

## Tried on

- ARGUED · Yang–Mills (2026-12-29), no direct use. The dimension in this bound would grow with every link in a configuration-space version. A uniform Green tail there would itself need a new estimate.
