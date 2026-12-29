---
name: Crossed image and kernel test for flattening rank
does: Lower-bound a reshuffled composite by density tests on the shared intermediate factor.
use_when: Two factorizations of a tensor reuse the same map with different spectator spaces.
kind: bound
field: Tensor ranks
status: proved
checked: CHECKED by Codex using the coefficient filtration and the projection commutator identity
source: https://hexagonmath.org/2612.09572v1 pp. 3–5, (4)–(7), Theorem 4
found: 2026-12-28
---

## Statement

**PROVED.** Over any field let \(Z:L\otimes F\to W\) have kernel \(J\) and rank \(v\), \(S\subset L\otimes E^*\) have dimension \(u\), \(\ell=\dim L>0,\ f=\dim F\). After shuffling factors, the rank \(p\) of \(Z\otimes1\) on \(S\otimes F\) is
\[
 fu-\dim((S\otimes F)\cap(J\otimes E^*)).
\]
Either test below, required for every \(P\subset L\), gives \(\ell p\ge uv\):
\[
 \dim Z(P\otimes F)\ge v\dim P/\ell,\qquad
 \dim(S\cap(P\otimes E^*))\le u\dim P/\ell .
\]
For a six-site tensor viewed as \(DEF\to ABC\), factor minimally as \(X:DE\to BL\) followed by \(Z:LF\to AC\) with spectators unchanged. Take \(S\) the image of \(B^*D\to LE^*\) reshaped from \(X\). Then \((\ell,p,u,v)=(r_{ACF},r_{ACE},r_{BD},r_{AC})\), where \(r_I\) is matrix rank at cut \(I\). By Proposition 3 either test gives \(r_{ABC}^4\le r_{AD}r_{BC}r_{EF}r_{ABE}r_{ABF}r_{ACE}r_{ACF}\).

## Why it works

**CHECKED.** Filter \(S\) by vanishing of initial coefficients in a basis of \(E^*\). The successive images \(P_i\subset L\) have total dimension \(u\). Intersection coefficients then lie in \(J\cap(P_i\otimes F)\), costing at most \((f-v/\ell)\dim P_i\). Filter \(J\) along \(F\) for the other test. Over complex Hilbert spaces let \(P,Q\) project onto the two extended spaces. Intersection dimension is at most \(\operatorname{Tr}PQ-\|PQ-QP\|_{HS}^2/2=\operatorname{Tr}((PQP)^2)\) by expansion and eigenvalues in \([0,1]\).

## Limits

The tests are sufficient. Large local ratios need not violate the seven-factor bound. I did not check all power-compression steps of Proposition 3.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — Test two overlapping gauge projections. Drop this route if projections commute or if near-unit eigenvalues fill the saving. An exact intersection bound omits near misses. **CHECKED** [Crossing two gauge stars](crossed-gauge-stars.md) gives a strict contraction on nonconstants. Its antisymmetric restriction also contracts in the abelian control. The upper bound on the centered loss remains open.
