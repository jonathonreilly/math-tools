---
name: Descending a sign correction by a trace of squares
does: Produces a scalar over the base field that turns an invariant norm class into a nonzero sum of squares.
use_when: A class is invariant up to sums of two squares but its representative lives upstairs.
kind: algebraic
field: Field theory
status: proved
checked: CHECKED by Codex — expanded both traces and the sum of squares over the Galois orbit.
source: https://hexagonmath.org/2612.09634v1 §6, proof of the generation theorem, power-of-two case
found: 2026-12-28
---

## Statement

PROVED within the proof. Let $D/K$ be finite Galois of characteristic zero. Suppose $t\in D^\times$ and $\gamma(t)/t$ is a sum of two squares in $D$ for every $\gamma\in\operatorname{Gal}(D/K)$. Some $w=1\pm t^{-1}$ has $a=\operatorname{Tr}_{D/K}(tw^2)\ne0$. Then $at$ is a sum of at most $2[D:K]$ squares in $D$ and positive at all real embeddings.

## Why it works

CHECKED. The traces differ by $4[D:K]$. For the nonzero one,
$$ at=\sum_\gamma (\gamma(t)/t)(t\,\gamma(w))^2. $$
The same computation works if the quotients need more squares, with proportional loss.

## Limits

This gives no two-square representation by itself. The paper separately passes up a cyclotomic tower and compensates a quadratic character. I did not check the full tower argument.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No use seen. Averaging signs in a field extension has no identified implication for transfer spectra.
