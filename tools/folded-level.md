---
name: Forcing a fold on the essential component
does: Locate a non-graph circle on a separated regular energy level by an extremal fiber and a sign change.
use_when: Many roots occur per fiber and they might otherwise belong to contractible islands.
kind: construction
field: Hamiltonian dynamics
status: proved
checked: CHECKED by Codex using uniqueness on the two extremal fibers and signed degree.
source: https://arxiv.org/abs/2612.39933 Lemma 4 and Corollary 5, pp. 5–6
found: 2026-12-26
---

## Statement

PROVED. Let \(\mu:\mathbb R\to\mathbb R,\ \nu:\mathbb T\to\mathbb R\) be nonconstant \(C^1\) functions on the line and circle respectively. Assume zero regular for \(K=\nu(x)-\mu(y)\). If on a compact interval \(I\), \(\mu(I)=\nu(\mathbb T)\) and \(\mu|_I\) is nonmonotone, \(K=0\) has an essential circle inside \(\mathbb T\times I\) whose projection to \(\mathbb T\) is not injective.

For \(H=-cy+by^{2n+1}+\nu(x)\), \(n\ge1\) integral, \(cb>0\), use
\(\beta=\frac{2n|c|}{2n+1}|c/((2n+1)b)|^{1/(2n)}\).
It suffices that \(h\pm\beta\) are regular values strictly inside the range of \(\nu\) for the level \(H=h\).

## Why it works

CHECKED. A preimage of either extremal height in the interior would have zero derivative simultaneously with an extremum of \(\nu\). Thus the two endpoints realize opposite extrema uniquely and transversely. Orient the interval from minimum to maximum. Just outside its ends the entire circles have opposite strict signs, trapping the component through a minimizing fiber. The fiber has one transverse crossing, giving absolute degree one. Hence this component also hits the maximizing fiber. Between the two it takes every height, including one with \(\mu'<0\). The consistently oriented tangent \((\mu',\nu')\) projects in both directions, excluding injectivity. For the polynomial choose \(\mu=h+cy-by^{2n+1}\). Its two turning heights lie inside the range, so the whole range preimage is an interval.

## Limits

A noncritical level alone need not fold. Persistence for the discrete map needs a twist interval, perturbation control and KAM. The paper invokes hyperbolic behavior in step 4. Analyticity alone allows degenerate extrema, for instance a potential with derivative proportional to \(\sin^3 x\). I did not verify persistence in that case.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · No evident application to Euclidean traces.
