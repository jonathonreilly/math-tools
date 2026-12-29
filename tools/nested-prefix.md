---
name: Doubling prefix discrepancies with frozen means
does: Converts a lower bound valid at every starting offset into twice that bound on a fixed longer word.
use_when: A proposed balancing theorem must control every prefix in a prescribed order.
kind: counterexample
field: Vector balancing
status: proved
checked: CHECKED by Codex — checked the nested invariant, offset quantifier and Euclidean normalization.
source: https://hexagonmath.org/2612.09631v1 §§2–3
found: 2026-12-28
---

## Statement

PROVED. Let $M$ be real $d\times n$, $d,n\ge1$, $E\subseteq\mathbb R$. Suppose every word of coefficients in $E^n$ and every $w\in\mathbb R^d$ satisfy $\max_{0\le j\le n}\|w+\sum_{i\le j}c_iM_i\|_\infty\ge a$. There is an explicit ordered matrix on $2d^2$ rows with the same property at $2a$. Each new column duplicates the magnitudes of a source column, hence has $\sqrt2$ times its Euclidean norm.

## Why it works

Use pairs $h_{\ell r}\pm z_{\ell r}$ for depth and row indices in $[d]$. A depth-$\ell$ original word adds $M_j$ in sequence to its means $h_{\ell,\cdot}$. At the bottom concatenate, for every tuple $(r_1,\dots,r_d)$, one word adding $M_j$ to the vector $(z_{\ell,r_\ell})_\ell$. Recursively put a copy of the next word into every one of the $n+1$ gaps of each original, including both ends. Every occurrence receives its own coefficient.

CHECKED. Choose a child where a mean has modulus at least $a$. Descend while this mean stays fixed. At the bottom all $d$ chosen means are large. Their designated difference word starts at an arbitrary offset, so one matching difference reaches $a$ in modulus. The larger absolute member of its pair is $|h|+|z|$.

## Limits

The bottom alone uses $nd^d$ columns. Starting at $[1]$ with $|c_i|\ge1$ gives $a=1/2$, hence after $k$ iterations and column normalization the lower bound is $2^{k/2}/2$. Prefix zero is essential. No conclusion for freely reordered vectors.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No direct use. A fixed multiscale order is compatible with the example, but scalar signed increments do not describe exact blocking.
