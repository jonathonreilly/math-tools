---
name: Jacobian state bound through a regular specialization
does: Pass a memory bound to a border linear realization at an input where intermediate divisions may fail.
use_when: The target map is regular at a structured point but an algorithm for it might divide by zero there.
kind: algebraic
field: Algebraic complexity
status: proved
checked: Codex checked the line argument and state count by hand. No verification of later Fourier lower bounds.
source: https://doi.org/10.5281/zenodo.25655419 §8.2 p. 40, Lemma 18
found: 2026-12-26
---

## Statement

PROVED. A fixed finite formal rational computation over a field $K$ uses fast memory of $M\ge1$ words, $Q$ single-word loads or stores, original inputs or constants initially and outputs read from final memory. Suppose its output map $F(x,y)$ is regular near a target $(x_0,y_0)$. Over the algebraic closure, each square restriction of $J_xF(x_0,y_0)$, up to invertible diagonal scalings and coordinate permutations, is in the Zariski closure of matrices realized by at most $2Q+M$ ordered linear states. Each state uses at most $2M$ earlier states or inputs in total. Each output reads a single scaled state or input, or zero.

## Why it works

CHECKED. Join the target to a point where all gate denominators are defined and nonzero. On this line only finitely many parameters are bad. At a good point work modulo the square of the ideal of $x$-increments. Products and reciprocals act linearly on the first-order parts with the constant parts frozen. In each segment of at most $M$ transfers only $M$ retained words and at most $M$ loads can supply external linear forms. A reload of a local store contributes nothing new. Register every store and each final retained word as a state. For $T=\max(1,\lceil Q/M\rceil)$ this uses at most $TM+Q\le2Q+M$ states. Any polynomial vanishing on the state class vanishes on the generic Jacobians and hence at the regular endpoint.

## Limits

Closure is essential. Individual gate coefficients need not remain bounded. Vary the base input as well as the parameter if denominators vanish along the entire fixed-input slice. A lower bound for exact realizations alone need not survive this reduction.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. Zariski closure preserves algebraic identities but gives no control over the operator norm or the cutoff dependence of inverses.
- Matrix rigidity (2026-12-26) — ARGUED, test whether an explicit Jacobian avoids the **closure** of a small linear computation class. An obstruction vanishing only at regular gate settings is insufficient.
