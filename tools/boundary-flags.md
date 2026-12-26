---
name: Monotone labels from a strongly proximal action
does: Create finite families of steps with opposite endpoint biases and no return from the first label to the second.
use_when: A path argument needs simultaneous departure and arrival sparsity at every group element.
kind: construction
field: Topological dynamics
status: proved
checked: Codex checked the separation argument and all three path properties by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Strong-Ulam-Stability-Characterizes-Amenability-October-5-2026/strong-ulam-stability.pdf §2, backward neighborhoods and the flag proposition
found: 2026-12-22
---

## Statement

**PROVED.** Suppose a discrete group \(G\) acts minimally by homeomorphisms on a nonsingleton compact Hausdorff space \(K\), and the orbit closure of every Radon probability in the weak-star topology contains a point mass. For \(N\ge1\) and \(0<\beta<1\), there are finite nonempty alphabets \(X_k,Y_{k-1}\) at each step \(1\le k\le N\), labels \(s_k(x,y)\in G\), and marks \(E,F\) on edges \(w\to v=w s_k(x,y)\). At fixed \(w,x\) at most a \(\beta\) fraction of \(y\) give \(F\). At fixed \(v,y\) at most a \(\beta\) fraction of \(x\) give \(E\), using the corresponding departure. After any \(E\), every continuation consists of \(E\)'s. Repetitions are allowed.

## Why it works

**CHECKED.** For any nonempty open \(U\) and distinguished \(\zeta\), take a continuous bump \(0\le f\le1\) supported in \(U\) attaining one. For every probability \(m\), move \((m+\delta_\zeta)/2\) by some \(s^{-1}\) close enough to the maximizing point mass that the average exceeds \(1-\beta/4\). Minimality allows that point. Thus \(s^{-1}\zeta\in U\), and the moved \(m\) integrates \(f\) above \(1-\beta/2\). The convex hull of these eligible translates meets the open cone of functions everywhere above \(1-\beta\). Otherwise a separating functional is positive by upward closure and normalizes to a contradicting probability. Rationalize the finite weights using the uniform margin. The resulting list sends every point into \(U\) by inverse steps except on a fraction below \(\beta\), and sends \(\zeta\) there for all steps.

Work backwards from \(U_N=K\). In \(U_k\) choose \(C>1/\beta\) disjoint nonempty open subsets \(U_{k,x}\). This is possible since an isolated point would force a finite transitive space with invariant uniform probability. Equalize the list lengths by repetition and set \(U_{k-1}=\bigcap_{x,y}s_k(x,y)U_{k,x}\), a neighborhood of \(\zeta\). Mark \(E\) iff \(v^{-1}\xi\in U_{k,x}\) for fixed \(\xi\in K\). The list controls departures, disjointness controls arrivals, and the backward inclusion forces persistence.

## Limits

**CITED** in §2, the existence of such a boundary for nonamenable groups. I did not rebuild that input. No quantitative alphabet bound results. For finite groups double counting edges rules out the conclusion when \(\beta<1/2\).

## Tried on

- **ARGUED · Yang–Mills (2026-12-22).** No direct use. In a measurable compact-group analogue Haar integration also contradicts the two counts for \(\beta<1/2\).
- **ARGUED · Quantitative Ulam stability (2026-12-22), open.** Explicit alphabet bounds would control how long a finite path witness has to be.
