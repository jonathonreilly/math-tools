---
name: Angular flux as a reciprocal-weight spectral barrier
does: Bound the first positive radial Neumann eigenvalue using two orbit radii instead of the unknown eigenfunction.
use_when: Two positive coordinates satisfy inverse-radius forcing equations with the same linear term.
kind: decay-and-gaps
field: Spectral geometry
status: proved
checked: Codex derived both flux equations and checked boundary terms and strictness by hand.
source: https://doi.org/10.5281/zenodo.25646725 §3, pp. 6–8, Lemma 3.1 and Propositions 3.2–3.4
found: 2026-12-26
---

## Statement

PROVED. On \([0,L]\) let smooth \(w,a,b>0\) obey
\[
 (wa')'=w(p/a-Na),\qquad (wb')'=w(q/b-Nb)
\]
with \(p,q>0\) and constant \(N\). Suppose \(a^2+b^2<1\) in the interior and \(J=w(ab'-ba')\) is positive inside with simple zeros at both ends. Then every positive Neumann eigenvalue of \(-w^{-1}(w f')'\) exceeds \((\sqrt p+\sqrt q)^2\). The second Dirichlet eigenvalue does also.

## Why it works

CHECKED. Subtraction cancels \(N\), giving \(J'/w=qa/b-pb/a\) and
\[
 -(J'/w)'=VJ/w,\qquad V=p/a^2+q/b^2>(\sqrt p+\sqrt q)^2.
\]
For a positive Neumann eigenvalue \(\mu\), \(G=wf'\) is nonzero, vanishes at both ends and satisfies the same reciprocal-weight equation with constant \(\mu\). Substituting \(G=J(G/J)\) gives
\[
 0=\int_0^L [J^2((G/J)')^2+(V-\mu)G^2]\,dt/w .
\]
The boundary term \(G^2J'/(wJ)\) vanishes linearly. Min–max with Neumann zero counted first gives the Dirichlet assertion.

## Limits

The sign of \(J\) is a geometric input. This proves the radial comparison. Other harmonic sectors need their own forms. The paper's separate continuation proof and quantitative covers were not fully checked.

## Tried on

- Yau's first eigenvalue conjecture for embedded minimal hypersurfaces in spheres (2026-12-26) PROVED application in the paper for the specified doubles. Test the flux for an interior zero on a proposed further family.
- Yang–Mills (2026-12-26) ARGUED. No direct use. Reduction to one radial variable omits other gauge-invariant states and the Haar weight can vanish at the endpoints.
