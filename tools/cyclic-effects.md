---
name: Cyclic averaging of sequential discrimination effects
does: Find a contraction of arbitrarily large prescribed state mass whose diagonal compressions are all at most the reciprocal of the partition size.
use_when: An abelian algebra has no centralizing normal positive functional and the approximant may depend on finitely many vector tests.
kind: construction
field: Von Neumann algebras
status: proved
checked: Codex checked the cross-state spectral cut, telescoping effects and conjugation direction by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Approximation-Paving-over-Arbitrary-Maximal-Abelian-Subalgebras-September-25-2026/Approximation-Paving-over-Arbitrary-Maximal-Abelian-Subalgebras-September-25-2026.pdf §7.2, small diagonal lemma and corollary
found: 2026-12-22
---

## Statement

**PROVED.** Let \(D\) be a maximal abelian unital self-adjoint subalgebra of a complex von Neumann algebra \(P\). Assume there is no nonzero normal positive functional \(\rho\) with \(\rho(dz)=\rho(zd)\) for every \(d\in D,z\in P\). Given a normal state \(\theta\), integer \(m\ge2\), and \(\alpha>0\), there are \(0\le s\le1\) in \(P\) and \(m\) orthogonal projections \(p_i\in D\) summing to 1 (zeros allowed), with
\[
 \theta(s)>1-\alpha,\qquad p_i s p_i\le p_i/m.
\]
Consequently every self-adjoint contraction \(x\) is approximated strongly by \(sxs\) of norm at most one with \(\|\sum p_i sxs p_i\|\le1/m\), at fixed \(m\).

## Why it works

In standard form let \(\xi_\theta\) be the natural-cone vector. The projections \(\xi\mapsto\sum_{q\in\mathcal Q}q\xi q\) decrease to zero over refinements in \(D\), since a central vector gives a centralizing functional. Independently label cells by uniform \(m\)th roots and form the diagonal unitary \(u\). Every nonidentity power up to \(m-1\) has expected cone overlap with \(\xi_\theta\) equal to its pinched overlap. Nonnegativity allows one labeling making all overlaps small. **CITED** standard form and Powers–Størmer then give nearly disjoint states \(\theta_j(z)=\theta(u^{-j}zu^j)\).

**CHECKED** by hand. For \(j\ne k\) take the positive support \(q_{jk}\) of \(\theta_j-\theta_k\), of \(j\)-mass at least \(1-\eta\) and \(k\)-mass at most \(\eta\). Let \(b_j\) cut the average over \(k\ne j\) at \(1-t\) from below. Then \(\theta_j(1-b_j)\le\eta/t\), while
\(\|b_j\xi_k\|\le\sqrt\eta+\sqrt{(m-1)t}\)
by bounding \(b_j(1-q_{jk})b_j\le(m-1)t b_j\).
Put \(V_0=1,\ V_{j+1}=(1-b_j)V_j,\ s_j=V_j^*b_jV_j\). The effects sum to \(1-V_m^*V_m\le1\). The error \(\|(V_j-1)\xi_j\|\) is at most the sum of earlier cross errors. First make \(t\) small, then \(\eta\), to get each \(\theta_j(s_j)\) close to one.

Set \(s=m^{-1}\sum u^{-j}s_ju^j\). Its conjugates sum to at most one, so compressing to any spectral projection of \(u\) gives the result. For strong approximation build \(\theta\) from all tests and their \(x\)-images. Use \((1-s)^2\le1-s\) and \(-s\le sxs\le s\).

## Limits

The \(s_j\) need not be projections. Any centralizing state would satisfy \(\theta(s)=\sum\theta(p_i s p_i)\le1/m\), directly excluding the conclusion for it. I did not rebuild the cited standard-form theory.

## Tried on

- **CHECKED — Yang–Mills (2026-12-22), failed on finite matrix truncations.** The normalized trace centralizes every diagonal. A successful use would need an entirely different corner and control of the discarded states.
- **ARGUED — approximate paving (2026-12-22), worked conditionally.** Combine this linear count with the companion's high moments on the centralizing corner as in [quadratic approximation](quadratic-approx.md).
