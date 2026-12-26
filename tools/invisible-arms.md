---
name: Test invisible couplings by cyclic subspaces and a local gate
does: Characterize when a source spectrum cannot see how two individually fixed force models are joined.
use_when: A local probe reaches two sites yet all mixed responses appear to cancel.
kind: rigidity
field: Spectral theory
status: proved
checked: Codex checked the reducing spaces, one-quantum expansion and rank-one gate identity.
source: https://arxiv.org/pdf/2612.41205v1, Supplement S1 A, PDF p. 9, (S5)–(S6)
found: 2026-12-26
---

## Statement

PROVED. Let \(T\) be a real symmetric \(n\times n\) hopping matrix and \(c,u,d\) distinct sites. Put \(G(z)=(zI-T)^{-1}\), with \(G_{cu},G_{cd}\) both nonzero as functions. Use a bath with free Hamiltonian \(B\), vacuum \(\Omega\) and forces \(F_u,F_d\). Consider the spectral measure at \(e_c\otimes\Omega\) of
\[
T\otimes I+I\otimes B+P_u\otimes F_u+P_d\otimes F_d,\qquad P_i=e_i e_i^*.
\]
Use self-adjoint realizations with the indicated block decompositions (bounded forces or the oscillator example below suffice). Compare any two baths separately unitarily equivalent on each triple \((B,\Omega,F_i)\), allowing different unitaries. All such comparisons give equal source measures iff \(G_{ud}\equiv0\), equivalently \((T^j)_{ud}=0\) for \(0\le j<n\). When invisible, any real nonzero gate \(T+vP_c\) makes the pair visible in this existential sense.

## Why it works

The moment test makes the cyclic spans from the two sites orthogonal by Cayley–Hamilton. They reduce all three electronic operators, so use a different bath unitary on each summand.

For necessity choose two bosons with one-particle energy matrix \(\omega\left(\begin{smallmatrix}2&1\\1&2\end{smallmatrix}\right)\), \(\omega>0\), vacuum and forces \(\lambda_i(b_i+b_i^\dagger)\). Reverse one sign. Parity preserves the separate laws. CHECKED the cross derivative of the source resolvent at zero is \(G_{cu}(z)G_{dc}(z)[G_{ud}(z-3\omega)-G_{ud}(z-\omega)]\). Symmetric and antisymmetric one-particle modes contribute opposite halves, and real symmetry doubles the two visit orders. A decaying rational function with a nonzero period vanishes. The gate adds \(vG_{uc}G_{cd}/(1-vG_{cc})\) to \(G_{ud}\) and divides each source amplitude by the same denominator.

## Limits

Complex hopping permits cancellation of visit orders. Visibility distinguishes some pairs only. I did not check the oscillator domain analysis or experimental simulations.

## Tried on

- Yang–Mills (2026-12-26) ARGUED, worth a diagnostic for the scalar-to-full-field question. Decompose a finite transfer space into symmetry sectors and test whether a proposed scalar probe misses a reducing block. CHECKED commuting symmetries preserve the whole cyclic span. Invisibility invalidates a totality assumption, without showing that any hidden block is gapless. A gate changes the dynamics. See coverage for a selection-rule test.
