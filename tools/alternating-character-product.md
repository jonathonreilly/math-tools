---
name: Alternating character products with local descent
does: Turns a scalar group-ring norm on an odd cyclic square into simultaneous prime-power restrictions on one root of unity.
use_when: Character quotients are controlled only at the prime varied, and several such comparisons must constrain the same number.
kind: algebraic
field: Combinatorial design theory
status: proved
checked: Codex by hand, projection divisibility, alternating pairing, single-prime and excess-valuation examples
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-circulant-Hadamard-conjecture-September-23-2026/paper.pdf §2.1 and §3, character comparison and alternating product proposition
found: 2026-12-22
---

## Statement

**PROVED.** Let \(u>1\) be odd, \(P=C_{u^2}\), \(I\) the set of prime divisors of \(u\), and \(x\in\mathbb Z[i][P]\) satisfy \(xx^*=u^2\,1_P\), where star conjugates coefficients and inverts group elements. Fix a generator of each primary component and a primitive \(p\)-th root \(\rho_p\). In character \(\chi_S\) send that generator to \(\rho_p\) for \(p\in S\) and to 1 otherwise. With \(x_S=\chi_S(x)\),
\[
 \Delta(x)=\prod_{S\subseteq I}x_S^{(-1)^{|S|}}\in\mathbb Z[i,\rho_p:p\in I]
\]
has order a power of \(p\) for **every** \(p\in I\). Thus it has odd order and is 1 if \(|I|\ge2\).

**PROVED (local input).** For a prime \(p\), localize \(\mathbb Z[\eta]\) at any maximal ideal above \(p\), where \(\eta\) is a root of unity of order prime to \(p\). Call this ring \(A\). If \(F,K\in A[C_{p^e}]\), \(e\ge1\), \(FK=p^e b\) for a unit \(b\in A\), both \(F(\rho_p)/F(1)\) and \(K(\rho_p)/K(1)\) are units of \(A[\rho_p]\) reducing to 1 modulo \(\rho_p-1\).

## Why it works

**CHECKED.** The unramified base has uniformizer \(p\). At \(e=1\) one of the two values at 1 is a unit and the two ratios are reciprocal. For \(e\ge2\) evaluate at a primitive \(p^e\)-th root \(\xi\). The two valuations normalized by \(v(p)=1\) sum to \(e\), so one is at least 1. Say it is \(F\). The shifted cyclotomic polynomial is Eisenstein, so \(A[\xi]\) has uniformizer \(\xi-1\), and the coefficients of the remainder of \(F\) modulo \(\Phi_{p^e}\) are divisible by \(p\) in the power basis. On projection to \(C_{p^{e-1}}\), \(\Phi_{p^e}\) becomes \(p\). Divide the projected \(F\) by \(p\), leave the other factor alone, and repeat. Both evaluation ratios survive each step. Complex conjugation need not preserve the chosen prime.

**PROVED.** At every prime over \(p\mid u\) specialize the *other* components first. Pair each \(S\) missing \(p\) with \(S\cup\{p\}\). The alternating product is now made of local units of residue one. Change the pairing direction at the next prime without changing the product. Elsewhere the scalar norm is already a unit. Intersecting the local rings gives integrality. Every complex embedding has \(|x_S|=u\), so the alternating product has modulus one in every embedding. Kronecker's criterion gives torsion. In residue characteristic \(p\), a root of order prime to \(p\) reducing to one is one by the geometric sum. Apply this to the prime-to-\(p\) part.

## Limits

**CHECKED.** For \(u=p^a\), \(x=u X\) gives \(\Delta=\rho_p^{-1}\) of order \(p\). In \(\mathbb Z[C_p]\) for odd \(p\), \(J=\sum_z z\) satisfies \(J^2=pJ\), so \(F=p-2J\) has \(FF^*=p^2\) and ratio \(-1\). The extra scalar valuation matters. I did not replay the algebraic number theory in Lean.

## Tried on

- **ARGUED • Yang–Mills (2026-12-22, no direct use).** Evaluating a continuous positive Boltzmann weight at twists supplies neither an integral character table of this form nor an exact scalar norm. Failure of either on the first plaquette ends this transfer.
- **ARGUED • Circulant weighing matrix existence (2026-12-22, open as a broader classification).** Check the primary orders against the weight valuations before trying the alternating product. Zero coefficients do not obstruct this first stage.
