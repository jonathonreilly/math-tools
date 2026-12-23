---
name: Robust signing before binary corrections
does: Pick a bounded integer displacement so no binary perturbation changes any row sign.
use_when: Two sign choices depend on one another through the right sides of linear systems.
kind: construction
field: Matrix games and discrepancy
status: proved
checked: CHECKED the sign-flip identity, box and rounding loss
source: https://hexagonmath.org/2612.05818v1 §5 Lemma 5.1 PDF p. 14, first step
found: 2026-12-22
---

## Statement

PROVED within Lemma 5.1. CHECKED generalization. For any integer $m\times m$ matrix $B$ without zero rows, $m\ge1$, and integer target $v_*\in\mathbb Z^m$, there exists an integer vector $v$ with $0\le v-v_*\le16m^2\mathbf1$ coordinatewise such that for every $j\in[0,1]^m$, $B(v-j)$ has the signs of $Bv$ and each component has magnitude greater than one.

## Why it works

Divide rows by their maximum absolute entries to obtain $u_i$. Set $c=v_*+8m^2\mathbf1$ and maximize $\|z\|_2^2$ over $z=c+8m\sum s_i u_i$, $s_i=\pm1$. Flipping one sign forces $s_i\langle z,u_i\rangle\ge8m\|u_i\|_2^2\ge8m$. Round coordinates. The rounding loss is at most $m/2$ per row and any further cube perturbation costs at most $m$. Every row scale is at least one. The maximal excursion in a coordinate is $8m^2$ before rounding. Apply independently to the transpose before making coupled binary choices.

## Limits

Existence by maximization is enough for this statement. The source also gives a terminating flip rule and an auxiliary binary encoding. I did not verify its implementation. The displacement is quadratic and may exceed other prescribed bounds.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. No apparent transfer. A sign choice that shifts Wilson couplings by a growing amount would change the theory. Natural use is avoiding ties in extremal matrix games.
