---
name: A single tilt transfers local bounds from a signed expansion
does: Converts small extensive logarithmic losses into a one-sided observable comparison and a bound on the fraction of spoiled neighborhoods.
use_when: Absolute summation loses an exponential in volume but one needs a spatial average of bounded tests.
kind: comparison
field: Constructive field theory
status: proved
checked: Codex derived the finite-measure inequalities and checked the powers used in the paper. The model-dependent zero-free estimates were not replayed.
source: https://github.com/marikgoldstein/qed3-mass-gap/blob/ae798153b56caf21b5efdfac843fa8aeece07744/paper/mass_gap_abelian_higgs_3d.pdf §12.1, Lemma 12.2 and Proposition 12.3 p. 49, also §11.3 pp. 45–46.
found: 2026-12-22
---

## Statement

**PROVED** (finite-measure form of the argument). Let $\sigma$ be a finite signed measure on configurations with auxiliary labels. Write $Z=\int d\sigma>0$, $A=\int |d\sigma|$. Let $H=\sum_{i=1}^V h_i$ be real with $|H|\le LV$. Its law under $\sigma/Z$ must be a probability, for example by an exact expansion for functions of $H$. Let $n\ge0$, $b,t>0$ and assume
\[
 \log(A/Z)\le \delta V,\qquad \log\left(A^{-1}\int e^{bn}|d\sigma|\right)\le\delta' V.
\]
Let $\nu$ be proportional to $e^{-tH}|d\sigma|$. Then
\[
 E_{\sigma/Z}H/V\ge E_\nu H/V-\delta/t,\qquad
 E_\nu n/V\le(\delta'+2tL)/b .
\]
If at most $Bn$ of the $V$ neighborhoods are spoiled at each configuration, the fraction whose $\nu$-probability of spoilage exceeds $u>0$ is at most $B(\delta'+2tL)/(bu)$.

**CHECKED** A useful supplier is a polynomial $P(\xi)$ for each of the signed, absolute and exponentially weighted sums, with the same positive constant term. If each has no zero and $|\log(|P|/Z_*)|\le m$ on $|\xi|\le W$, $W>1$, with positive value at 1 and common $Z_*>0$, then both losses are at most $8m/[V(W-1)]$.

## Why it works

**CHECKED** Put $A_t=\int e^{-tH}|d\sigma|$. Jensen gives $-t E_{\sigma/Z}H\le\log(A_t/Z)=\log(A/Z)-\log E_\nu e^{tH}\le\delta V-tE_\nu H$. Bound tilt variation by $e^{2tLV}$ for the second estimate and count incidences for the third. For the supplier take $h=\log(P/P(0))$ with $h(0)=0$. Then $\Re h\le2m$ and Schwarz on $h/(4m-h)$ gives $|h(1)|\le4m/(W-1)$ for $m>0$. The zero case follows by constancy.

**PROVED** In the source, $V=M^3$, $n$ counts covered cubes, $b=\kappa_0/8$, $\delta,\delta'\le2e^{-\ell^2}$, $t=e^{-\ell^2/2}$, $L=O(P^4)$ with $P=O((1+\ell)^4)$. A radius $\ell^2$ neighborhood costs at most $(2\ell^2+1)^3$. Both the exceptional fraction and the remaining bad probabilities can be taken $\le e^{-\ell^2/8}$ for large $\ell$.

## Limits

**CHECKED** It compares one average in one direction. It does not approximate the full signed measure by its absolute value. The tilted positive law still needs its own local estimate. To reverse the direction, change the sign of $H$ and use the opposite tilt.

## Tried on

- **ARGUED · SU(2) Yang–Mills (2026-12-22), open.** Try a bounded sum of local response tests evaluated on the physical variables in a signed decomposition. First see if $\delta/t$ and $B(\delta'+2tL)/b$ can both beat the desired margin for one $t$ uniformly in cutoff. Reject separate extensive estimates as a way to compute an order-one pressure difference.
- **ARGUED · Four-dimensional nonabelian confinement (2026-12-22), untested.** A possible use is controlling density of exceptional blocks before a Wilson-loop estimate. A small spatial density alone permits an entire spanning sheet.
