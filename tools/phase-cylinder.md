---
name: Phase-weighted cylinder projection
does: Collapses a finite gauge cylinder sum to one line per orbit with trivial stabilizer phase.
use_when: Boundary data are labeled redundantly and changing trivialization multiplies amplitudes by phases.
kind: algebraic
field: Finite gauge theory
status: proved
checked: Codex checked the projector, orbit rank, and a cancellation example by hand.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/dijkgraaf-witten-crane-yetter.html §§4–5, QN 2.11, 2.14–2.15 and 3.5
found: 2026-12-28
---

## Statement

**PROVED** application to finite-group flat colorings in the paper. **CHECKED** action version. Let finite $H$ act on finite $X$ on the left. Let $c:H\times X\to U(1)$ satisfy $c(gh,x)=c(g,hx)c(h,x)$. In counting measure on $X$,
$$
(Pf)(x)=|H|^{-1}\sum_{h\in H}\overline{c(h,x)}f(hx)
$$
is the orthogonal projector onto functions with $f(hx)=c(h,x)f(x)$. Each orbit supplies exactly one dimension if $c(-,x)$ is trivial on $H_x$ and zero otherwise. For any invariant weight $w$, $\sum_x w(x)/|H|=\sum_{[x]}w(x)/|H_x|$.

## Why it works

Change variables $h\mapsto hg$ in $(Pf)(gx)$ and use the phase law. The image transforms correctly, invariant sections are fixed and taking the adjoint permutes summands by inversion. An orbit vector is determined by its value at one point. Two transports to the same point agree precisely when stabilizer phases cancel. With a nontrivial character, the average kills the orbit, even a singleton with a sign action.

**CITED** in the triangulated 3D application $H=G^v$ changes the chosen points at $v$ surface vertices. Summing flat extensions with fixed top boundary and dividing by $|G|^{V-v}$ for $V$ cylinder vertices realizes the phase average. The phase comes from transgressing the 3-cocycle.

## Limits

The scalar orbit formula counts automorphisms. It cannot replace the phase calculation for a cylinder. I did not reconstruct the transgression or the higher categorical extension to points. A curved cylinder with a nonconstant positive weight need not be idempotent.

## Tried on

- Yang–Mills (2026-12-28) — **ARGUED, failed as a direct projector onto one state.** Test a cylinder on a single SU(2) loop. Gauge averaging projects to class functions and fixes both the constant and the fundamental character. The physical transfer still has to suppress the latter. The same issue occurs for U(1).
