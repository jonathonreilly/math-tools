---
name: Two-outcome reduction preserving testing gaps
does: Replace a likelihood comparison by mean-preserving two-point splits with at least as much labeled variation.
use_when: One needs sharp worst cases under constraints on both marginal laws of likelihood ratios.
kind: counterexample
field: Statistical decision theory and martingale transport
status: proved
checked: CHECKED by Codex by computing both row means and the absolute increment after exchange
source: https://hexagonmath.org/2612.09477v1 §5 Proposition 9 pp. 8–9
found: 2026-12-29
---

## Statement

PROVED. Let \((U,V)\) have a finite nonnegative joint law with \(EU=EV=1\) and \(E[(V-U){\bf1}_{U\ge t}]\ge0\) for all t. There is a finite coupling with the same two marginals, \(E[V\mid U]=U\), and no smaller \(E|V-U|\). It is a mixture of blocks with one initial value and at most two final values per block. Thus entropy \(E[U\log U]\) and every hinge gap \(E[(V-t)_+-(U-t)_+]\) are unchanged.

## Why it works

Write atom probabilities \(q_i\). Match deficits \(q_i(U_i-V_i)_+\) in decreasing U order to surpluses \(q_j(V_j-U_j)_+\) at \(U_j\ge U_i\). Upper tails guarantee capacity. For matched amount \(\lambda\), split masses \(x=\lambda/(U_i-V_i),y=\lambda/(V_j-U_j)\) off the two atoms. Exchange \(m=\lambda/(V_j-V_i)\) of their V coordinates. Because \(V_i<U_i\le U_j<V_j\), \(m<\min(x,y)\). The first row gains exactly \(\lambda\) in weighted V and the second loses it. The gain in expected absolute increment is \(2m(U_j-U_i)\). Keep balanced atoms. Each row is a separate block.

## Limits

The joint likelihood law can change. On new labels with masses q, set \(r=qU,\ s=qV\). Each block has the same total under both, and r minimizes every hinge among redistributions inside the blocks by Jensen. CITED mass-exchange precedent. This is a worst-case reduction, not an identification of original labels.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED. Open as a falsifier of arguments using only two likelihood marginals. The rearrangement need not preserve locality, reversibility or the powers of a transfer matrix. A two-state example satisfying reversibility is given in coverage.md.
