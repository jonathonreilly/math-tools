---
name: Two-level secants for compatible transfer traces
does: Transports a two-period trace bound to longer periods and across a growing side.
use_when: One partition array is a positive trace in every direction and the number of excited levels is uncontrolled.
kind: decay-and-gaps
field: Statistical mechanics and power sums
status: proved
checked: Codex checked the secants, one-side step and a separate return to half time by hand. No proof replay.
source: https://zenodo.org/records/25653821/files/01_The_Yang_Mills_Mass_Gap.pdf?download=1 Paper I pp. 8–11
found: 2026-12-26
---

## Statement

**PROVED.** Let $w$ be a finite or countable probability vector, $0<b<1$, $1/2<m<1$, $n=1-m$. Suppose $\sum w_i^b\le m^b+n^b$. Then $\max w_i\ge m$, $\sum w_i^v\le m^v+n^v$ for $b<v<1$ and $\sum w_i^v\ge m^v+n^v$ for $v>1$.
For $Z(t)=\sum_i\lambda_i^t$ finite positive at the periods used, with the same $\lambda_i\ge0$, take $w_i=\lambda_i^L/Z(L)$, $m=(1+e^{-y})^{-1}$, $t=bL$. Equivalently $\log Z(t)/b-\log Z(L)\le d_b(y)$ with $d_b(y)=\log(1+e^{-by})/b-\log(1+e^{-y})$. One may raise $t<L$ at fixed $y$ or raise $L$ to $uL$, $u>1$, at fixed $t$ and replace $y$ by $uy$.

## Why it works

**CHECKED.** Since $\sum w_i^b\ge(\max w_i)^{b-1}$ the maximum exceeds $1/2$. Merge the others to see it is at least $m$. On $z=w_i^{b-1}$ the extended secant through $m^{b-1},n^{b-1}$ majorizes $z^{(v-1)/(b-1)}$ when $b<v<1$. All positive entries are outside the intervening interval. For $v>1$ convexity reverses the comparison and the slope becomes negative. Average with weights $w_i$.

## Limits

**CHECKED.** To change a spatial length $L$ to $uL$ one needs symmetry and a common spectrum in that direction as well. The new left side is at most $u\ell(by)/b-\ell(uy)$ with $\ell(y)=\log(1+e^{-y})$. A trace estimate only at time at least the largest spatial length need not hold at half that time.

## Tried on

- Yang–Mills mass gap (2026-12-26). **CHECKED · conditional hand application.** For a symmetric four-length array with positive power sums at every even length for every fixed even triple, let $p_s=2\log Z(s,2s,2s,2s)-\log Z(2s,2s,2s,2s)$. At even $s\ge1024$, $p_s\le1/16$ gives $p_{256s}<1/100$ by the rounded time schedule in the scan §10. **ARGUED · open.** A broken permutation symmetry invalidates the step. No such physical-scale seed is supplied.
