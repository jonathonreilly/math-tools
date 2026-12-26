---
name: Reading a matrix multiplication factor from transfer algebras
does: Computes all uniform rectangular multiplication factors by three gcds of simple block sizes.
use_when: A trilinear form may hide repeated matrix indices after invertible slot changes.
kind: algebraic
field: Tensor structure
status: proved
checked: CHECKED by Codex by moving matrix units through the three slots.
source: https://hexagonmath.org/2612.08200v1, Section Which index graph does the product determine, Uniform dense factors theorem
found: 2026-12-26
---

## Statement

PROVED. Let $T$ be a nonzero real trilinear form on finite-dimensional $U_0,U_1,U_2$, concise (no nonzero vector in any slot annihilates all evaluations). With cyclic indices form
\[
E_v=\{(P,Q)\in\mathrm{End}(U_v)\times\mathrm{End}(U_{v-1}): T\circ_v P=T\circ_{v-1} Q\}
\]
with product $(PP',Q'Q)$. In the quotient by the radical write $E_v/\mathrm{rad}(E_v)=\prod_s M_{d_{vs}}(D_{vs})$ over real division algebras, and put $g_v=\gcd_s d_{vs}$. Then $T$ is equivalent by independent invertible changes to $\mathrm{tr}(ABC)\otimes S$ with corresponding slots grouped and matrix shapes $a\times b,b\times c,c\times a$ iff $a,b,c$ are positive divisors respectively of $g_0,g_1,g_2$.

## Why it works

A uniform factor gives a unital matrix algebra acting across a shared index. Its diagonal units split each simple module into equally sized pieces over its division ring. Conversely repeat each real matrix diagonally in every block. CITED Wedderburn–Malcev lifts this embedding through the radical. Actions from neighboring types commute on their common slot by transferring both operators to the two other slots and using conciseness.

CHECKED with matrix units $e,f$ on either side of $x\in U_0$, put $x_{ih}=e_{1i}xf_{h1}$. Then $x=\sum e_{i1}x_{ih}f_{1h}$. Inserting analogous expansions into $T$ moves $f_{1h}$ across to $f_{h'1}$, giving $\delta_{hh'} f_{11}$ and similarly for the other indices. Restriction to the three corners is $S$.

## Limits

Uniform factors require unital embeddings. An isolated big block or the total real dimension does not suffice. Independent slot changes need not preserve positivity or conditioning. I did not verify the more general masked-graph reconstruction.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED useful only to test exact multiplicity claims at finite truncation. One block size coprime to the candidate side rules it out. Even successful extraction does not bound the transfer spectrum.
- Matrix multiplication exponent (2026-12-26) — ARGUED inspect tensor constructions for a hidden exact dense factor before seeking a degeneration. The divisibility test cannot exclude degenerations.
