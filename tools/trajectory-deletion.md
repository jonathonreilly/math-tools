---
name: Delete sparse steps along injective trajectories
does: Bound the required number of sparse permutations by the agreement of the target with a single coordinatewise map.
use_when: Removing the costly gates collapses a circuit to a small class, and the desired target is injective.
kind: bound
field: Circuit complexity
status: proved
checked: Codex reconstructed the deletion induction, the factorial tail and the explicit rotation witness for arbitrary codes. No check of the matching depth upper bound.
source: https://arxiv.org/pdf/2612.37473v1 Lemma 12, Proposition 13 and Corollary 14, §6, PDF pp. 11–12
found: 2026-12-29
---

## Statement

PROVED · Fix \(m\ge3,d\ge2,\ 1\le n\le m^d\), a fixed code injection \(e:[n]\to X^d\), \(|X|=m\), and a permutation \(P\) of the grid moving \(\sigma\) points. Programs alternate arbitrary layers \(G(x)_i=f_i(x_i)\) and \(P\). If \(s\) uses of \(P\) realize a permutation \(\pi\) of the code, then
\[
 \sigma s\ge n-\max_G|\{u:Ge(u)=e(\pi(u))\}|.
\]
For uniform \(\pi\) on \([n]\), except with probability at most \(m^{dm}/t!\), every such program satisfies \(\sigma s\ge n-t+1\), for any fixed integer \(1\le t\le n\).

PROVED · A deterministic witness gives \(\sigma s\ge n-m-(m^d-n)\). For \(e([n])=Y^d\), the witness gives \(n-|Y|\).

## Why it works

CHECKED · Trajectories on the code stay distinct, since a collision persists until output. Mark every input hit by the support at each use, at most \(\sigma\) per use. On unmarked inputs, deleting all occurrences of \(P\) leaves each successive position unchanged by induction. The resulting unary layers compose to one. The marked inputs may behave arbitrarily.

CHECKED · For fixed \(G\) and a specified \(t\)-set at most \((n-t)!\) permutations agree there. Summing first over the sets costs \(1/t!\) in probability and then over the \(m^{dm}\) possible layers gives the stated bound. For the witness rotate coordinates by one place wherever the rotated tuple stays in the code, then biject the unused inputs and outputs. At most \(m^d-n\) assignments need completion. Agreement on a rotated tuple forces \(x_{i+1}=f_i(x_i)\) cyclically. The first coordinate determines the tuple. On a product code rotation needs no completion.

## Limits

Fix the architecture before sampling the target. Probability bounds above one and negative lower bounds are vacuous. With noninjective outputs a single moved point can carry many inputs. A version for varying supports charges their sum if deleting them still leaves a single layer.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) — A sparse defect could be counted this way only for deterministic propagation without mergers. All boundary data can reach a common interior state in one positive Wilson step. Failed at the injectivity condition.
- ARGUED · Explicit circuit lower bounds (2026-12-29) — The rotation gives a witness for the restricted model. General Boolean gates lack the support and agreement restrictions. No extension established.
