---
name: Recovering a spine colouring from commuting meridian operators
does: Separate a skein space into single colouring lines and give explicit projectors using only edge observables.
use_when: A global basis is constrained at vertices but one has access only to commuting loop measurements.
kind: algebraic
field: Quantum topology
status: proved
checked: Codex checked separation, the interpolation projectors, the genus-two count at order five and the small spacing. The handlebody basis theorem is imported.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/bhmv-kirby-melvin.html §§2–3 and 6, BJ 6.34 citing BJ 6.30–31
found: 2026-12-28
---

## Statement

**PROVED** in BJ 6.34 with **CITED** handlebody reduction. Take a genus \(g\ge1\) oriented Heegaard splitting of the three-sphere, \(A\) a primitive root of odd order \(N\ge3\). In one handlebody choose disjoint meridian discs bounded by a framed pants system on the splitting surface (one curve for a torus), with a trivalent deformation-retract spine dual to the discs, one transverse intersection per corresponding edge and none otherwise (circle spine for the torus). On the complex Kauffman bracket module of that handlebody modulo the left radical of the gluing pairing with the other, let \(M_e\) insert the corresponding boundary curve in its surface framing.

There is a simultaneous basis with one line for each edge colouring by \(L=\{0,2,\ldots,N-3\}\) satisfying all triangle inequalities at each vertex and vertex sum at most \(2N-4\). The zero colouring is the empty link. The eigenvalue on edge \(e\) of colour \(m\) is \(u_m=-A^{2m+2}-A^{-2m-2}\).

## Why it works

**CITED** reduction of inadmissible intersection patterns lowers crossing count. The basis transfers from the standard splitting because each test curve bounds a disc and is trivial modulo two there.

**CHECKED.** Equal eigenvalues give \(m+1\equiv\pm(n+1)\pmod N\). The minus sign would force two positive odd numbers below \(N\) to sum to odd \(N\). Thus
\[
 P_\sigma=\prod_e\prod_{m\in L\setminus\{\sigma(e)\}}
 \frac{M_e-u_m I}{u_{\sigma(e)}-u_m}
\]
is rank one on an allowed colouring and zero on a forbidden one. On a theta graph at \(N=5\) the triples are \(000\), three permutations of \(022\), and \(222\). The last saturates the sum bound.

## Limits

**CHECKED.** For \(A=e^{2\pi i/N}\), \(|u_0-u_2|=O(N^{-2})\) by the cosine expansion. Polynomial coefficients can be poorly conditioned even when the exact spectral projectors are orthogonal. No uniform bound on the cost of implementing these polynomials follows.

## Tried on

- **ARGUED — Yang–Mills (2026-12-28), failed as a direct truncation.** Test uniform separation of two fixed low colours as the level grows. It already fails above. More fundamentally, Wilson integration has unbounded representation labels and no proved finite fusion quotient.
