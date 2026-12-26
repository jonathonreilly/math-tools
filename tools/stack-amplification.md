---
name: Stack depth bounds future amplification
does: Control every later relative error in an expanding simulation from the data depth at the instant of injection.
use_when: Individual steps can expand errors but each expansion consumes a previously stored symbol.
kind: multiscale
field: Reflected diffusions and computability
status: proved
checked: Codex by hand, suffix telescoping and explicit relative error constant
source: https://hexagonmath.org/2612.08159v1 §6 affine machine, §7.3 escape proposition and final error sum
found: 2026-12-26
---

## Statement

PROVED in the escape proof, in the following scalar form. For $s\ge0$ suppose $L_0=\rho>0,\ L_t\ge A^{t-s}L_s/2$ for $t\ge s$, $\Delta_0=0$, and
$$
0\le\Delta_{s+1}\le A a_s\Delta_s+K L_s^{3/4},\qquad
a_s\ge0,\quad 1\le w_s\le C\Lambda^s,\quad a_s w_{s+1}\le w_s .
$$
Take $K\ge0,\ \Lambda\ge1,\ A>\Lambda^4$. Then uniformly in $t$,
$$
\Delta_t/L_t\le \frac{2^{5/4}KC\Lambda}{A(1-\Lambda A^{-1/4})}\rho^{-1/4}.
$$

## Why it works

PROVED. For a base-$\Lambda$ register of depth $d$, use $w=\Lambda^d$. Popping multiplies by $\Lambda$ while consuming one unit of depth. Pushing does the reverse. With at most one push per turn, $C=\Lambda^{d_0}$ suffices. This controls the whole future of an error even along a long run of pops.

CHECKED. An error injected after step $s$ sees slope product at most $w_{s+1}/w_t$. Divide its contribution by $L_t$ to get at most $2KC\Lambda^{s+1}L_s^{-1/4}/A$. Use the growth bound again and sum. The index $s+1$ costs one factor $\Lambda$.

## Limits

The paper takes $A=16\Lambda^4$. The bound requires the intended branch itinerary up to the first putative exit. Use a strict margin to prevent that exit. I did not check the entire clock, universal machine, or the reported formalization.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Open as error control only. In a coarse graining, try charging expansion of a discarded mode against a depth that must fall on re-entry. Kill the proposal if a repeated scale cycle expands that mode while restoring the depth, or the injection size is only logarithmically small against exponential amplification. This accounting could also hold for U(1) and supplies no group-specific gain.
