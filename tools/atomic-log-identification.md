---
name: Separating a logarithmic response from atomic nuisance terms
does: Identifies a hidden directed transition probability from a local response even with an unknown countable mixture of resolvents.
use_when: Differentiating an entropy cost produces a logarithm and a purely atomic transform.
kind: rigidity
field: Inverse probability
status: proved
checked: Codex checked the signed measure identity and its uniqueness by hand.
source: https://doi.org/10.5281/zenodo.25647341 §26, Theorems 49–50, pp. 103–105.
found: 2026-12-26
---

## Statement

PROVED (identification step). If near zero a known real function has the form
\[
 F(s)=\log(1+sa)+\int_{[0,1]}\frac{s}{1+sv}\,d\lambda(v)
\]
with \(0\le a\le1\) and finite signed purely atomic \(\lambda\), then both \(a\) and \(\lambda\) are unique.

## Why it works

CHECKED. The logarithm is the same transform of Lebesgue measure restricted to \([0,a]\). Its sum with the nuisance measure is determined by the Taylor series, since all moments on a compact interval determine a finite signed measure. Separate the diffuse and atomic parts. Distinct endpoints differ by a whole interval of density one.

PROVED application. For Poisson reproduction write \(P\) for the offspring mean and \(R\) for its reversal with respect to the intensity. When the observed entropy minimum at mean \(t\mu\) is \(\int[t\log(t/Rt)-t+Rt]\,d\mu\), its normalized derivative is \(\log h-P(h-1)\), \(h=t/Rt\). Take \(t=1+s1_{\{z\}}\), subtract this derivative at \(x\) from \(\log t(x)\). Then \(a=R(x,z)\) and the atomic weights at \(R(y,z)\) are \(P(x,y)(1_{\{z\}}(y)-R(y,z))\) for countable states of finite row mass.

## Limits

A diffuse nuisance can absorb the interval exactly. Exact analytic data are used. I did not check the full infinite-forest change of measure proving the entropy identity or the finite-moment refinements.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, untested as a diagnostic only. A compact finite-volume transfer operator may give atomic spectral terms. Test whether the nuisance measure acquires a continuous component in the limit. Even exact spectral identification gives no uniform bound on near-vacuum weight.
