---
name: Three-edge update for a fixed reset mask
does: Reduce a change of reset policy to three local probability edits in a parity detector graph.
use_when: A stored binary measurement sometimes seeds the next round and sometimes gets cleared.
kind: construction
field: Quantum error correction
status: proved
checked: Codex substituted the state recursion and checked the last-round cancellation by hand. No simulator or Lean archive replay.
source: https://doi.org/10.5281/zenodo.25654802 §2.2 p. 4, Proposition 1
found: 2026-12-26
---

## Statement

PROVED at the single-ancilla parity level. Over $\mathbb F_2$ take rounds $0\le t<R$, $R\ge2$, external fixed binary reset mask $r_t$, hidden postmeasurement bit $a_t$, physical syndrome including premeasurement faults $b_t$, classical bit error $c_t$ and reset error $e_t$. Assume
$$a_0=b_0,\quad a_{t+1}=b_{t+1}+(1-r_t)a_t+r_te_t,\quad y_t=a_t+c_t.$$
Set $D_0=y_0$, $D_1=y_1+r_0y_0$, and for $2\le j<R$ set
$$D_j=y_j+r_{j-1}y_{j-1}+(1-r_{j-2})y_{j-2}.$$
For checks with final data parity $m$, use $D_R=m+y_{R-1}+(1-r_{R-2})y_{R-2}$. Omitted first and final checks terminate edges at a boundary.

Relative to all zero resets, switching $r_t$ on, $0\le t\le R-2$, moves the classical error edge $(t,t+2)$ to $(t,t+1)$ and adds the reset error edge $(t+1,t+2)$. Contributions from the $b_j$ stay fixed.

## Why it works

CHECKED. Replace $a_j$ in $D_j$, leaving $a_{j-1}$ with coefficient one. Its substitution cancels $a_{j-2}$. This leaves $b_j+b_{j-1}$ plus the two possible reset errors and explicit readout terms. The final detector similarly leaves $m+b_{R-1}+r_{R-2}e_{R-2}+c_{R-1}$. Merge independent Bernoulli probabilities by $p+q-2pq$, undo a known $q$ from total $p$ by $(p-q)/(1-2q)$.

## Limits

Removal is singular at $q=1/2$. Independence and the unchanged physical fault process are required for probability updates. A mask chosen by leakage observations can itself reveal faults. Full multi-ancilla software agreement was tested. No optimal-decoding conclusion.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen. Noncommuting transport does not obey the binary cancellation rule.
