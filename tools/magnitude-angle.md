---
name: Angular separation invisible to ordinary alpha persistence
does: Separate a continuous family of three-point neighborhoods with identical anchored counts and alpha barcodes.
use_when: One needs a certificate that an additional geometric feature carries information missed by radial and topological summaries.
kind: counterexample
field: Metric geometry and materials modeling
status: proved
checked: Codex independently checked the obtuse triangle filtration and solved the weighting equations. Lean 4.37.1 checked the angle polynomial for the SU(2) test.
source: https://arxiv.org/pdf/2612.40517#page=10 Propositions 4.1–4.2, pp. 10–12
found: 2026-12-26
---

## Statement

**CHECKED** (Proposition 4.1 refers to a supplement). In Euclidean space take \(OA=OB=d>0\) and \(\sqrt2d<s=AB<2d\). As \(s\) varies, counts at every radius about \(O\) and ordinary alpha persistence over any field in every degree are unchanged. For \(t>0\), the magnitude \(\mathbf1^T(e^{-t|x_i-x_j|})^{-1}\mathbf1\) of the full triple increases strictly with \(s\) and equals
\[
 1+2(1-e^{-td})^2/(1+e^{-ts}-2e^{-2td}).
\]

## Why it works

The two short edges enter at \(d/2\). Since \(O\) lies inside the diameter disk of \(AB\), the first empty circle through \(A,B\) also passes through \(O\). Thus the final edge and triangle enter simultaneously. Only two finite component bars die, both at \(d/2\). The equal endpoint weights \(w\) satisfy \((1+e^{-ts}-2e^{-2td})w=1-e^{-td}\) after eliminating the central weight. The denominator exceeds \(1-e^{-2td}>0\).

**PROVED** (Proposition 4.2). For distinct points sorted by distance from an anchor, at fixed \(t\), factor the kernel once as \(LL^T\) with \(L\) lower triangular. Sum the first \(m\) squares of \(L^{-1}\mathbf1\) to get the magnitude of each radius prefix of size \(m\). Leading blocks give the identity. Include all tied distances together.

## Limits

This is a separation example, not injectivity. The alpha claim ignores zero-length intervals. At extreme \(t\) the distinction becomes small. The supplement and predictive experiments were not replayed.

## Tried on

- Yang–Mills (2026-12-26) — **CHECKED**, worked for an exact local test. Take two SU(2) loops based at the same vertex, with unit quaternions \(X=(1+\sqrt3\,n)/2,\ Y=(1+\sqrt3\,m)/2\) for imaginary unit axes \(n,m\). Both have chord distance one to the identity. Write \(s=|X-Y|\). Then \(s^2=3(1-n\cdot m)/2\) and
  \[
  1-\operatorname{Re}(XYX^{-1}Y^{-1})=\tfrac12|XY-YX|^2=\tfrac12 s^2(3-s^2).
  \]
  The first equality follows by taking the squared distance of \(XY\) and \(YX\), the second from the quaternion cross product. On \(\sqrt2<s\le\sqrt3\) the radial counts and alpha bars are constant, and magnitude recovers \(s\). Commuting axes have only \(s=0,\sqrt3\). The upper endpoint is a direct counterexample to treating larger magnitude as stronger noncommutativity. The interior distinguishes noncommuting pairs, including against a circle subgroup. ARGUED, open for pressure. Local noncommutativity supplies no decay estimate between distant slices.
