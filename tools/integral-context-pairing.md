---
name: Integral context pairing
does: One integer matrix gives minimal realization dimensions after every scalar reduction.
use_when: A multilinear machine must preserve answers to all tree experiments, including over composite moduli.
kind: algebraic
field: Automata and module theory
status: proved
checked: Image after base change, generator count and lift by Codex (hand check)
source: https://hexagonmath.org/2612.05807v1 §10, Theorem 10.1, pp. 40–44
found: 2026-12-22
---

## Statement

PROVED. Fix finitely many integer preparation vectors in $\mathbb Z^n$ including zero, finite-arity multilinear operations, linear scalar readouts and optionally ordinary addition. Build the lattice $L$ spanned by ground term values and the dual lattice $D$ spanned by the linear parts of all one-hole contexts ending in readout. In integer bases form $H_{ji}=d_j(u_i)$ with positive Smith entries $h_1|\cdots|h_r$. The least dimension of a free module realizing all ground answers with the same operation types is $r$ over $\mathbb Q$ or $\mathbb Z$ and $\#\{i:m\nmid h_i\}$ over $\mathbb Z/m$, $m\ge2$. With addition the least deterministic state count modulo $m$, allowing arbitrary encodings, is $\prod_i m/\gcd(m,h_i)$.

## Why it works

CHECKED. Close the preparation lattice under operations on basis tuples. Pull readouts back through one slot at a time filling sibling slots from that basis. Both ascending chains stabilize by finite generation. Addition contributes only a constant in a context besides its one-hole coefficient. After changing scalars, observable reachable combinations form the **image** of the reduced pairing. Its prime-power generator counts are the numbers of nonzero Smith ideals. These are nested prefixes, so the largest equals the count stated. Any competing realization has this quotient of its reachable submodule. Conversely lift outputs on free basis tuples along a minimal surjection onto the image, then extend multilinearly. Addition over a finite ring realizes every linear combination by repetition.

## Limits

Reducing an abstract lattice quotient first can give a wrong count, as $H=(2)$ modulo two shows. Stabilization gives no efficient bound. I did not verify all later resource-classification consequences.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. Open as a finite truncation diagnostic. Pair reachable boundary tensors with allowed gluing contexts before estimating discarded sectors. Rank over rationals detects exact invisibility only. Reject any norm claim inferred from rank, since diagonal entries $1,\varepsilon$ retain rank two for every nonzero $\varepsilon$.
