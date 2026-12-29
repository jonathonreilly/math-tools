---
name: Root triple test for an adjoint involution
does: Recognize a full-torus subgroup as the connected centralizer of an element whose square is central.
use_when: An ambient reflection group specifies the root subsystem and rank-two information is available.
kind: algebraic
field: Spherical varieties
status: proved
checked: Codex checked the parity equivalence and the adjoint lift, without rechecking the classification.
source: https://hexagonmath.org/2612.07581v1 §§2–4, triple lemma and endoscopic element
found: 2026-12-28
---

## Statement

PROVED — Let $J$ be a connected reductive subgroup of a complex connected reductive group $G$ containing a maximal torus $T$ of $G$. Write $\Psi\subseteq\Phi$ for the two root systems with respect to $T$. Then $J=Z_G(s)^\circ$ for some $s\in T$ with $s^2\in Z(G)$ iff every triple $\alpha,\beta,\alpha+\beta$ of ambient roots meets $\Psi$. In particular the paper applies this criterion to the image of the adapted spherical dual map for a full-rank spherical homogeneous space of a connected reductive group over an algebraically closed field of characteristic zero with reductive stabilizer.

## Why it works

CHECKED — Root brackets give sum closure and negation gives difference closure. Exactly two members of a triple are therefore impossible. With at least one, the sign $+1$ in $\Psi$, $-1$ outside, multiplies under root addition. Extend the simple signs to the root lattice and induct on height to recover all signs. In $T/Z(G)$ multiply the fundamental coweights evaluated at $-1$ for the omitted simple roots. Any lift has central square, and its connected centralizer has exactly the desired torus and root subgroups. Conversely such an element's signs multiply, excluding an all-minus triple.

## Limits

CITED — Knop–Schalke identifies the reflection data. Losev's classification is used to get plane intersections and the additional root-length information in §3. I did not audit those tables. A plane hit alone can miss a specific triple. The lift itself need not square to the identity, as seen for $\operatorname{diag}(i,-i)$ in SU(2).

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No direct estimate. Rank one has no addition triples, so the criterion is vacuous precisely for the proposed SU(2) test. A symmetry decomposition would still need quantitative decay.
