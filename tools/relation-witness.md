---
name: Short relations on an unknown subspace
does: Replaces a union over binary subspaces by a union over sparse relations and fresh indices.
use_when: Many short collisions must vanish on some adaptively chosen subspace.
kind: counting
field: Combinatorics and circuit complexity
status: proved
checked: Codex — recounted witnesses and checked the exposure order and Fourier coefficients
source: https://hexagonmath.org/2612.08343v1 §§3–5, Fourier criterion and main proof
found: 2026-12-26
---

## Statement

PROVED, extracted probability bound. Take independent random rows, each giving a linear form \(a_i\) on \(\mathbb F_2^n\), \(1\le i\le m,\ m\ge2\). Fix \(1\le k\le n\). For every \(k\)-plane \(U\) let \(E_i(U)\) depend only on row \(i\), with
\(\Pr(E_i(U),a_i|_U=v)\le p\) for every \(v\).
For a \(k\)-plane \(W\) call a set of two or four distinct indices a relation if its sum vanishes on \(W\). Let \(B(W)\) be their union. Except on an event of probability at most \(n m^{8n} p^n\), the following holds.

If every \(U\), nonzero \(h\) and bit \(b\) have at least \(9n\) indices satisfying \(E_i(U)\) and \(a_i(h)=b\), then for every \(W,h\ne0\) (with \(W\) a \(k\)-plane) each bit occurs at least twice outside \(B(W)\). When \(3\mid m\), the Boolean function detecting a nonzero Hamming weight modulo three of \((a_i(x))_i\) has nonconstant XOR difference along \(h\) on every coset of \(W\).

## Why it works

CHECKED. Choose at most \(n-k\) relations whose **forms** span all relation sums. Their common kernel contains \(W\). Fix a canonical \(U\) in that kernel. On failure, at least \(9n-1\) good indices belong to relations. Greedily mark \(n\) more relations with a fresh good index each, since fewer than \(8n\) positions are used before each choice. For fixed lists expose the spanning rows first, then each new relation with its mark last. The mark must hit a specified restriction, costing \(p\). Each list entry, even marked, has at most \(m^4\) choices. Never condition the estimate on coverage itself.

Over \(\mathbb F_3\) the Boolean function is the square of the sum of sign characters. Clean pairs have unique nonzero frequencies by symmetric difference. Translation flips the coefficient of a mixed pair and preserves that of a same-bit pair, excluding both equality and complementation.

## Limits

ARGUED. Coverage and small atoms must hold together. The paper uses repeated samples from mixtures of bases and reserves a bit flip. I did not verify the cited code construction.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use. Plaquette constraints share links and do not give the fresh independent rows required here.
