---
name: Two witnesses for convergence from dense rows
does: Detect closure in one first-order formula even when rows omit their limit points.
use_when: Every closed set has exactly one representative, visible through an arbitrary dense subset.
kind: logic
field: Model theory and coalgebra
status: proved
checked: CHECKED both implications, including the nonconvergent constant sequence
source: https://hexagonmath.org/2612.05836v1 §§3.1–3.2, Theorem 3.3 pp. 5–7
found: 2026-12-22
---

## Statement

PROVED. Start with one type at depth zero and give each vertex the set of previous types of its outgoing neighbours as its next type. Assume each coherent history occurs exactly once (successive projections forget one depth, starting with the constant projection). Use the cylinder topology. The relation $y\in\overline{S(x)}$, where $S(x)$ is the outgoing row, is uniformly first-order definable from edges alone.

Here is the test. Use row membership as membership. Finite sets have unique codes, so use Kuratowski pairs. Recognize finite ordinals $i$ by requiring membership to strictly linearly order $S(i)\cup\{i\}$ with $i$ greatest, every member's row contained in $S(i)$, and the row empty or having a greatest member. Let $\Omega$ be the unique point whose row contains all such ordinals and at most itself in addition. Code $(z_i)$ by a row having exactly one pair $(i,z_i)$ at each finite index. For proposed limit $a$, put $D=\{(i,z_i),(i,a):i<\omega\}$. For **each** $b\ne a$ require two distinct $w$ satisfying
$$D\subseteq S(w)\subseteq D\cup\{(\Omega,a),(\Omega,b)\}.$$
For closure ask for such a sequence in $S(x)$ with $a=y$.

## Why it works

Full histories give a compact metric inverse limit. A closed set is determined by its finite projections, which themselves specify one history for its representative. A row is dense in its represented set and must contain isolated points. Pairing is a closed embedding by its two-level coordinate formula. Finite-index pairs are relatively isolated, so closure encodes any sequence. For convergence the two upper bounds with and without $(\Omega,b)$ are different closed sets and both work. For a wrong subsequential limit $b$, both optional pairs are already in the closure, forcing just one representative.

## Limits

CHECKED why an edge test alone fails. A constant sequence away from the proposed limit can omit the true limit pair in its dense row. The two-witness test still rejects it. Finite-level fullness does not ensure the required representatives. I did not audit the later interpretability or inner-model results.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. No direct use. A family of subsequential lattice limits lacks the unique coding of all closed sets. The natural setting is definability of modal saturation.
