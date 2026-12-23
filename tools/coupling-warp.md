---
name: Interior reparameterization test for a scale induction
does: Test whether a proposed induction actually uses the calibrated trajectory.
use_when: A proof uses monotone coupling order, a starting band and a far tail but no interior quantitative comparison.
kind: counterexample
field: Mathematical physics
status: conditional
checked: Report treats the initial numerical certificate as a hypothesis
source: [3D SU(2) induction note](https://github.com/altair-veyr/su2-3d-lattice-gap/blob/c002e66efe45540ef6af0d2bca04fd9d9b03d5ea/osare-astra-15/README.md#L85-L107) English statement and finite-volume estimate [2026-12-22 L525](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-22-astra63.md#L525)
found: 2026-12-22
---

## Statement

In a positive parameter half-line fix $0<a<x<y<b$. There is a smooth increasing diffeomorphism $\phi$ equal to the identity on $(0,a]$ and $[b,\infty)$ with $\phi(x)=y$ and $\phi\ge\mathrm{id}$. Thus any property invariant under these changes cannot force a numerical conclusion at $x$ that fails at $y$. The cited periodic 3D SU(2) example uses $B=10^{28000}$, identity through 2 and from $5B$, and $\phi'\ge1/2$. For $1.76<\beta\le1.80$ it reports $e_\phi(8;2\beta)>10$ while its initial cubic certificate implies $e_\phi(4;\beta)<0.05$, where $e_\phi(s;t)=2\log Z_{\phi(t)}(s,2s,2s)-\log Z_{\phi(t)}(2s,2s,2s)$.

## Why it works

Flow a smooth nonnegative vector field supported in $(a,b)$ equal to one on $[x,y]$ for time $y-x$. In the source, tree gauge and three return holonomies give $Z_b$ of order $b^{1-3v}$ at each fixed volume $v$, so the balanced defect grows like $\log b$.

## Limits

The arbitrary smooth construction guarantees monotonicity, not a uniform derivative floor. The numerical instance uses extra estimates. A fixed physical calibration may disallow reparameterization.

## Tried on

- Yang–Mills mass gap (2026-12-22): Worked as a conditional stress test of order-only induction. Changing the 3D family does not refute any calibrated four-dimensional Wilson bound.
