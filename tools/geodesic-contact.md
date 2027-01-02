---
name: Isolating a bad time by first contact in geodesic space
does: Replace a global convex foliation by one transverse contact with a compact set of bad geodesics.
use_when: Transport propagates a locally unique directional representation and two times have complementary vertical variations.
kind: local-to-global
field: Integral geometry
status: proved
checked: I checked the tilt argument, Jacobi dimension count and sign of the section. The local analytic theorems are external.
source: https://arxiv.org/pdf/2612.35865v1 §2, PDF pp. 3–5, Theorem 2.1
found: 2026-12-26
---

## Statement

**PROVED.** On a compact simple Riemannian manifold of dimension \(n\ge2\) (strictly convex boundary, nontrapping, unique geodesics and no conjugate points), take a smooth real function \(w\) on its unit tangent bundle satisfying \(Xw=F_x(v,\ldots,v)\) for geodesic vector field \(X\) and smooth symmetric rank-\(m\) tensor \(F\), \(m\ge0\). A regular point has a neighborhood where \(w\) is evaluation of a smooth symmetric rank-\((m-1)\) tensor, or zero if \(m=0\). Suppose the nonregular set \(\Sigma\) is nonempty and compact over the interior. Let \(\kappa\) map a unit vector to its oriented geodesic. Take a chart ball in geodesic space disjoint from \(\kappa(\Sigma)\) and tangent to it at \(\gamma\), with defining function \(\beta>0\) inside and nonzero boundary differential. Exactly one lifted time on \(\gamma\) is nonregular. At that point \((p,v_0)\), for any local smooth unit field \(V\) through \(v_0\), \(s(x)=-\beta(\kappa(x,V(x)))\) satisfies
\(s(p)=0,\ ds_p\ne0,\ ds_p(v_0)=0\), and \(s<0\) implies regularity of \((x,V(x))\).

## Why it works

**PROVED.** At the first or last bad time, a vertical tilt into the ball would give a fixed regular neighborhood at its far end. At nearby times on the good side the whole tilt segment is regular. Local representing tensors glue along it by polynomial uniqueness on open direction sets. The far tensor solves the transport equation in every direction over its fixed base neighborhood, again by polynomial uniqueness. Flow back from the good time within that neighborhood, contradicting the bad point. Thus \(d\beta\) annihilates the projected vertical subspace at both extreme times.

**CHECKED.** In the \(2(n-1)\)-dimensional normal Jacobi space these subspaces consist of fields zero at the given time, each of dimension \(n-1\). Distinct times give zero intersection by absence of conjugate points. No nonzero covector annihilates both. At the single contact, \(d(\beta\circ\kappa)\) is nonzero, horizontal and kills the flow, giving the section assertion.

## Limits

**CITED.** Turning this geometry into injectivity uses the two analytic continuation theorems A and B. Conjugate points invalidate the complement argument. The separate formalizations were not verified here.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No direct use. There is no given transport of a locally unique tensor representation in transfer time.
- **ARGUED · Tensor tomography with conjugate points (2026-12-26).** Test whether a contact can be chosen whose extreme bad times are nonconjugate. A conjugate pair blocks this specific argument even if other geodesics behave well.
