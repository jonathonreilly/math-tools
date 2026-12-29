---
name: Removing single-edge loops from quadratic moments
does: Controls centered Ising quadratic moments by traces of order at least two even when the first trace is large.
use_when: Centering is essential and a direct positive pairing majorant puts the lost mean back.
kind: bound
field: Statistical mechanics
status: proved
checked: Codex checked the simpler even-moment specialization and a direct count of the pairings. The agreement-set association is a premise.
source: https://doi.org/10.5281/zenodo.25646328 §§3.1 and 5.3, pp. 3–4 and 8–9, proof of (5.6)
found: 2026-12-27
---

## Statement

**PROVED** (specialization of the pairing step). Let \(X\) be a finite zero-field ferromagnetic Ising vector with two-point matrix \(G\), \(X'\) an independent copy, \(S=(X+X')/2,\ T=(X-X')/2\). Assume the agreement set \(\{i:X_i=X'_i\}\) is positively associated. Let \(D\) be real symmetric with nonnegative entries. For integer \(k\ge1\), suppose \(\operatorname{Tr}((DG)^j)\le B^j\) for \(2\le j\le 2k\), \(B>0\). Then
\[
\mathbb E|X^tDX-\mathbb E X^tDX|^{2k}
 \le 4^{2k}((2k-1)!!)^2 B^{2k}.
\]

## Why it works

**CHECKED** Jensen against \(X'\) replaces the centered quadratic by its difference, \(4 S^tDT\). Conditional on the agreement set the two sign systems live independently on complementary induced graphs with doubled couplings. A product moment of \(S\) increases with that set, a product moment of \(T\) decreases, by the Griffiths inequalities. Thus their joint moment is bounded by the product of separate moments. Expand each in the two independent spins and use the **CITED** ferromagnetic Wick upper bound. Each allocation retains only compatible pairings, and the absolute allocation weights sum to one.

There are \(2k\) slots of each type. Pair them independently. Each matrix edge joins different types, so it cannot close itself by a pairing. Each resulting cycle of \(j\) edges contributes \(\operatorname{Tr}((DG)^j)\) with \(j\ge2\). There are at most \(((2k-1)!!)^2\) diagrams. In the paper two extra external slots create an open chain as well. It uses triangular inversion of independent-copy differences to handle mixed centered powers.

## Limits

**PROVED** The paper supplies agreement-set association in its setup. I did not independently check the full open-chain estimates or the multiscale arm construction. Entrywise nonnegativity matters in the majorization. For signed \(D\) the same proof pays for entrywise absolute values.

## Tried on

- **CHECKED** Yang–Mills (2026-12-27), failed for centered plaquette traces already on one open SU(2) Wilson plaquette at large \(\beta\). For independent copies of a centered variable of variance \(v\) and fourth moment \(m_4\), expansion gives \(\operatorname{Cov}(S^2,T^2)=(m_4-3v^2)/8\). Haar measure gives \(x=\tfrac12\operatorname{tr}U\) density proportional to \(\sqrt{1-x^2}\) on \([-1,1]\) by slicing the unit three-sphere. Integrating the other three links leaves that law tilted by \(e^{\beta x}\). Hence \(Y=\beta(1-x)\) has density proportional to \(e^{-y}\sqrt{y(2-y/\beta)}\) on \([0,2\beta]\). Domination by \(\sqrt{2y}e^{-y}\) times each fixed monomial gives moment convergence to Gamma with shape \(3/2\), rate one. Its first four moments by integration by parts are \(3/2,15/4,105/8,945/16\). After centering, \(m_4-3v^2=9\), so the required nonpositive covariance is strictly positive for all sufficiently large \(\beta\). Scaling back preserves the sign. This rules out a general local inequality, without deciding the interacting periodic case. [Lean](../work/Replica.lean) checks the exact limiting arithmetic only ([log](../work/replica.log)).
