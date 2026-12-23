---
name: Binary soft counts by losing branches
does: Bound the expected number of all near-optimal patterns under independent perturbations.
use_when: After conditioning, each binary coordinate has its own fresh linear coefficient.
kind: counting
field: Random optimization and spin glasses
status: proved
checked: CHECKED by Codex — checked the two different conditioning orders and the half-line integral.
source: https://hexagonmath.org/2612.05721v1 — §2, A binary partition bound and Projection and entropy
found: 2026-12-22
---

## Statement

PROVED. For nonempty $\mathcal A\subset\{-1,1\}^q$, deterministic real offsets $u_x$, independent real $J_i$, write $f_x=u_x+J\cdot x$, $M=\max f_x$. For $s>0$ and $a_i=\sup_b E e^{-2s|J_i-b|}$,
$$E\sum_{x\in\mathcal A} e^{-s(M-f_x)}\le\prod_i(1+2a_i).$$
If densities are bounded by $b_i$, the sharper product is $\prod_i(1+b_i/s)$. Multiply either bound by $e^{s\Delta}$ for the expected number within $\Delta\ge0$.

## Why it works

For each prefix keep the better continuation. Conditional on $J_q$ these terms are a problem on $q-1$ coordinates with adjusted offsets. CHECKED. Condition instead on the prefix coefficients for the discarded terms. If the maxima at fixed last sign are $A_\pm\pm J_q$, the **globally** losing sign loses by $2|J_q-(A_--A_+)/2|$. At each two-child prefix its term bounds the smaller one. Integrate the gap factor over each losing half-line at cost at most $b_q/(2s)$, then apply induction to each fixed-sign prefix problem. Single children add no discarded term.

## Limits

Offsets can encode arbitrary conditioned interactions but must be independent of the remaining perturbations. Tree edge products of Ising spins leave one global sign. I did not check the paper's full temperature process.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED. No immediate application. A Wilson tree gauge removes redundant variables and does not supply independent random energetic splittings.
