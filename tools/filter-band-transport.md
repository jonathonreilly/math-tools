---
name: Exact band transport by a separated-frequency inverse
does: Transport a spectral projector through arbitrary internal band crossings by inverting only the cross-band commutator.
use_when: Eigenvectors cannot be chosen consistently but a continuous spectral cut has a uniform empty interval above it.
kind: comparison
field: Operator theory and quantum dynamics
status: proved
checked: CHECKED by Codex by differentiating the commutation and projection identities in finite dimension. Limit-state transport was not replayed.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/automorphic-equivalence-gapped-phases.html §6, AY 2.7–9, AY 2.14 and AY 2.2
found: 2026-12-28
---

## Statement

**PROVED** AY 2.9, finite matrix case. Let \(H(s)\) be a differentiable self-adjoint matrix path on a compact interval, one-sided at the endpoints. Let \(\mu(s)\) be continuous, \(\gamma>0\) and \(\operatorname{spec}H(s)\cap(\mu(s),\mu(s)+\gamma)=\varnothing\) throughout. Put \(P(s)=1_{(-\infty,\mu(s)]}(H(s))\). Take real \(W\in L^1(\mathbb R)\) with \(\int W(t)e^{i\omega t}dt=-i/\omega\) for \(|\omega|\ge\gamma\). If a differentiable unitary \(U\) satisfies
\[
U'=-iD U,\qquad D=\int W(t)e^{itH}H'e^{-itH}\,dt,
\]
then \(P(t)U(t)U(s)^*=U(t)U(s)^*P(s)\). For \(C^1\) paths \(D\) is continuous and the initial-value problem has a unitary solution.

## Why it works

**CHECKED**. Locally put a fixed cut in the middle of the gap. The projection is differentiable by a resolvent contour even at an internal degeneracy. Differentiating \(P^2=P\) kills both diagonal blocks of \(P'\). In an instantaneous eigenbasis take \(a\) above and \(b\) below the cut. Differentiating \([H,P]=0\) gives
\[
P'_{ab}=-H'_{ab}/(E_a-E_b)=-iD_{ab}.
\]
The opposite block follows by adjunction, hence \(P'=i[P,D]\). The three terms of \((U^*PU)'\) cancel. Only cross-band frequencies are prescribed. For the specific signed-tail filter in [the locality entry](gapless-filter-locality.md), \(\|W\|_1\ge1/\gamma\) by evaluating at \(\gamma\).

## Limits

The estimate concerns subspaces. Levels inside them and on their complement can move. A diagonal path with fixed ground vector and closing excitation energy illustrates why transported eigenvectors alone prove no spectral bound. The infinite-volume conclusion of AY 3.6 needs an exhausting sequence, controlled interactions, a uniform gap over a narrowing bottom band and convergence of the local flows.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28).** Following the vacuum from strong coupling would assume control of the separating interval on the way. Even a transported rank-one projector leaves the thermal population of the complement unknown. This fails as an independent proof of the entrance estimate.
