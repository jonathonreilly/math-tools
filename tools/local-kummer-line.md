---
name: Intrinsic Kummer line at a nonsplit multiplicative prime
does: Identify the transported local Kummer condition by inertia and dimension even when the residue torus has 5-torsion.
use_when: A torsion congruence must preserve a local Selmer condition at a prime congruent to minus one.
kind: algebraic
field: Arithmetic geometry
status: proved
checked: CHECKED by Codex by hand for the dimension and inertia argument conditional on local Tate theory.
source: https://doi.org/10.5281/zenodo.25657474 §3, Thm 3.1(vi), pp. 2–3
found: 2026-12-26
---

## Statement

PROVED. Let p be prime, \(p\ne5,\ p\equiv-1\bmod5\). Suppose E,F over \(\mathbb Q_p\) have nonsplit multiplicative reduction, neither minimal discriminant valuation divisible by 5, and \(\psi:E[5]\simeq F[5]\) is Galois equivariant. Then ψ transports the images of local points modulo 5 under Kummer. Each image equals the image in cohomology of the unique inertia-fixed line in the respective 5-torsion.

## Why it works

CITED inputs are twisted Tate uniformization, local Euler characteristic and the local point index formula. With unramified quadratic character χ the line is \(\mu_5(\chi)\), Frobenius +1, quotient character χ with Frobenius −1. Nonzero unipotent inertia follows from the valuations, so ψ respects the line. CHECKED. The quotient has no invariants, making the line map on \(H^1\) injective. The line is trivial and its Tate dual has no invariants, so its \(H^1\) has dimension one. The norm-one torus supplies the identity component, with index prime to 5, so its Kummer image contains the local condition by functoriality. This condition also has dimension one since the local 5-torsion is that line.

## Limits

If inertia becomes trivial, the intrinsic-line argument ceases to apply. Isomorphism is a hypothesis. Matching a finite sample of Frobenius traces alone does not supply it. I did not replay the database scan, Hesse certificates or the rest of the local case split.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no Yang–Mills use seen. This addresses a local obstruction in the visibility problem for the Tate–Shafarevich group. It cannot establish a global companion or rank.
