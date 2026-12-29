---
name: Reserve a root on an excluded branch even at a collision
does: Improves a degree bound on admissible solutions by counting a forbidden solution with multiplicity.
use_when: Elimination introduces a second continuous real branch and a denominator can vanish where the branches meet in projection.
kind: counting
field: Real algebraic geometry
status: proved
checked: CHECKED by Codex for the collision factor, sign separation and crossing count. No audit of the model-specific determinant or interval certificates.
source: https://doi.org/10.5281/zenodo.25652676 §§3.2–3.3 pp. 6–8 Lemmas 6–12 and Theorems 9 and 13
found: 2026-12-26
---

## Statement

PROVED in the paper's specialization. CHECKED abstract version. Let a nonzero real polynomial \(P\) of odd degree \(N\) have positive leading and constant coefficients. Admissible solutions inject into positive roots \(u\), satisfying \(d(u)n(u)\ge0\) for real polynomials \(d,n\). Fix \(r>0\) and require
\[
P\in\langle (X-r)n,(X-r)d,dn\rangle .
\]
Suppose a continuous auxiliary branch crosses a target value somewhere on \(u>0\), e.g. by opposite endpoint limits. At each such crossing require \(P(u)=0\), \(d(u)n(u)=-h(u)d(u)^2\) with \(h(u)>0\), and \(d(u)=0\Rightarrow u=r,\ n(u)=0\). Then at most \(N-2\) admissible solutions exist.

If the admissible solutions correspond bijectively to all roots of a continuous scalar level equation on an interval and a subclass crosses strictly upwards, that subclass has size at most \(\lfloor(N-1)/2\rfloor\).

## Why it works

CHECKED. Reserve a negative root by the signs at zero and minus infinity. A crossing on the other branch with \(d\ne0\) has the wrong sign to be admissible. If \(d=0\), both \(d,n\) vanish at \(r\). Each generator is divisible by \((X-r)^2\), so even if a valid solution projects there it consumes just one of at least two copies. This is why the branch identity must survive without division. Between two upward crossings another level root is compulsory by continuity, giving at least \(2k-1\) roots for \(k\) such crossings.

## Limits

Do not count a second branch twice without proving the multiplicity at coincident projections. The sign of a reduced determinant can force a crossing orientation given an appropriate determinant–slope identity. The converse stability inference is generally false.

## Tried on

- Yang–Mills (2026-12-26), ARGUED, no use seen. A closed scalar polynomial count for a finite approximation would still give neither a transfer spectral weight nor a uniform volume estimate.
