---
name: Repeating a factor to balance an essential period
does: Turn torsion gluing into a polarized threefold with a period ratio growing as the four-thirds power of the gluing level.
use_when: A period bound must beat a linear height cost and a skew period basis spoils the naive quotient.
kind: construction
field: Arithmetic geometry
status: proved
checked: CHECKED by Codex by computing the two isogeny degrees, period annihilators and metric ratio. Period theorem and compactification input taken as cited.
source: Periods and CM estimates https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-E-times-CM-Component-of-Zilber-Pink-for-Curves-in-A2-September-24-2026/build/paper.tex#L287-L349 | Essential period on a threefold https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-E-times-CM-Component-of-Zilber-Pink-for-Curves-in-A2-September-24-2026/build/paper.tex#L824-L955 | Orbit bound https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-E-times-CM-Component-of-Zilber-Pink-for-Curves-in-A2-September-24-2026/build/paper.tex#L978-L1022
found: 2026-12-26
---

## Statement

PROVED. Let \(E,F\) be elliptic curves over a number field \(k\) of degree \(d\), \(E\) non-CM and \(F\) CM with all its endomorphisms defined over \(k\). Let \(\theta:F[n]\to E[n]\) be a \(k\)-isomorphism, \(n\ge1\). At one embedding take reduced period bases \(e_1,e_2=e_1\tau_E\) and \(f,f\tau_F\). Write \(y=\Im\tau_E,\ b=[\Lambda_F:\operatorname{End}(F)f]\), \(u=\lceil y^2\rceil,\ v=\lceil y\rceil\). There is a polarized threefold \((B,L)/k\) isogenous to \(E^2\times F\), with stable Faltings height \(h_F(B)\le2h_F(E)+h_F(F)+\log n\), top intersection degree \(6n^4uv\), and period \(\omega\) lying in no proper abelian Lie subspace such that
\[
 \frac{(\deg_L B)^{1/3}}{\|\omega\|_L^2}\gg\frac{n^{4/3}}{b^2+1}.
\]
CITED Gaudron–Rémond bounds the left side by \(O(d\max(1,h_F(B),\log\deg_LB))\).

## Why it works

Lift \(\theta^{-1}(e_i/n)\) to \(f_i/n\) and take endomorphisms \(\beta_i f=bf_i\), possible by the index. Quotient by the graph \(p\mapsto(\theta\beta_1 p,\theta\beta_2 p,p)\) on \(F[n]\). The last coordinate makes the quotient degree exactly \(n^2\). The map back factoring multiplication by \(n\) thus has degree \(n^6/n^2=n^4\). Pull back the product line bundle of degrees \(u,1,v\) along that map. The height inequality uses CITED isogeny height comparison.

In product Lie coordinates \((be_1,be_2,f)/n\) is a quotient period. An annihilator to \(E\) would give an integer relation between its periods, and one to \(F\) would kill a nonzero vector. Semisimplicity excludes all proper abelian subvarieties. Pullback cancels \(n^{-2}\) in the squared norm. The remaining cost is \(O(b^2u/y+b^2y+v/\Im\tau_F)=O((b^2+1)y)\), while \((uv)^{1/3}\ge y\).

## Limits

No coprimality with \(b\) is needed. The large auxiliary endomorphisms affect membership, not the graph order. If \(E\) is CM the annihilator argument can fail. To deduce an orbit bound one must control \(b\) and both heights. In the paper a separate boundary argument gives the linear cost. Then \(n^{4/3}\ll n d^7\) implies \(n^2\ll d^{42}\).

## Tried on

- Yang–Mills (2026-12-26, ARGUED, no direct use). Replicating a field does not produce a torsion graph, a polarization degree, or an arithmetic period inequality.
- Higher-dimensional Zilber–Pink (2026-12-26, ARGUED, untested). In a mixed product with a CM summand, check whether one torsion graph can realize a full set of independent period directions over the endomorphism algebra before counting degrees.
