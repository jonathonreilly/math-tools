---
name: Extracting a common feature set from repeated witnesses
does: Finds a positive-mass subfamily sharing controlled feature lists at every tolerance.
use_when: Each exceptional feature must occur in two positions and tuple weights obey a two-coordinate comparison.
kind: concentration
field: Arithmetic combinatorics
status: proved
checked: CHECKED by Codex by a weighted double count and an explicit summable loss schedule.
source: https://hexagonmath.org/2612.08185v1, §3 Positive weight controls the primes of all summands, Common prime sets lemma
found: 2026-12-26
---

## Statement

PROVED for prime supports. CHECKED abstract version of its argument. Let $\nu$ be a probability on a finite set $X$ and $W$ a finite measure on $X^m$, $m\ge2$, with total mass at least $\kappa>0$. For every pair $i\ne j$ assume $W((x_i,x_j)\in E)\le K\sqrt{(\nu\otimes\nu)(E)}$. Features $p$ have nonnegative weights $w_p$, incidence sets $E_p\subset X$, and $\sum_p w_p\nu(E_p)\le CH$ with $H>0$. For each tuple let $F$ be any set of features each incident to at least two positions. Write $w(S)=\sum_{p\in S}w_p$.

There is a subfamily of mass at least $\kappa/2$ and common sets $S_s$ for all integers $s\ge1$ such that
\[
w(S_s)\le CH\,2^{3s}/b,\qquad w(F\setminus S_s)\le 2^{-s}H
\]
for any $b>0$ small enough that $K{\binom{m}{2}}^{3/2}\sqrt{Cb}\le\kappa/2$.

## Why it works

Take $S_s=\{p:\nu(E_p)\ge t_s=b2^{-3s}\}$. The expected weight shared by two independent samples outside this set is at most $CH t_s$ by squaring frequencies. CHECKED write $L=\binom m2$. A bad tuple forces one pair to share weight $>2^{-s}H/L$. Markov, the assumed square-root comparison and a union bound cost at most $K L^{3/2}\sqrt{Cb}\,2^{-s}$. Sum once over $s$. In the paper a nonconstant split-prime valuation has both extremes repeated in a zero sum by the nonarchimedean triangle inequality applied at conjugate primes. At least one extreme differs from the reference point.

## Limits

A single occurrence does not yield the square of its frequency. The comparison must hold for arbitrary pair events, with a constant uniform over the sequence. The later derivative-copy argument uses additional CITED arithmetic inputs which I did not rederive.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED test gauge-invariant representation sums for feature repetition imposed by singlet constraints. A lone nontrivial representation cannot fuse to the identity, but a given high-spin label need not repeat. Three distinct admissible spins 1, 2 and 3 already kill the exact-label version. A coarser test remains open.
