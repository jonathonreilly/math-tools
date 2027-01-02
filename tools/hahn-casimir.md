---
name: Compact spin realization of a discrete-series block
does: Replace a same-sign noncompact coupling at fixed excitation by an ordinary SU(2) coupling and a sign diagonal.
use_when: A tridiagonal recurrence has Hahn birth and death coefficients and total excitation is conserved.
kind: algebraic
field: Orthogonal polynomials and representation theory
status: proved
checked: Codex checked the diagonal and off-diagonal ladder coefficients and eigenvalue ordering.
source: https://arxiv.org/pdf/2612.37284 §2.2 Lemmas 2.7–2.9 and §3.1 Lemma 3.1, PDF pp. 17–21
found: 2026-12-29
---

## Statement

PROVED. For integers $a,b,L\ge0$ put $B(x)=(x+a+1)(L-x)$, $D(x)=x(L-x+b+1)$, $0\le x\le L$. Take the symmetric tridiagonal $H$ with diagonal $B+D$ and upper entries $-\sqrt{B(x)D(x+1)}$. Let $J$ be the total spin of factors with twice-spins $L+b,L+a$. Embed $x$ as the pair of excitations $(x,L-x)$ above the two lowest weights, by $E$. Put $Z_{xx}=(-1)^x$. Then
\[
 H=ZE^*J_+J_-EZ.
\]
At $s=(a+b)/2$ its degree-$n$ eigenvector is the signed product-coordinate vector of the coupled state $|s+n,-s\rangle$, eigenvalue $n(n+a+b+1)$, $0\le n\le L$. Fix phase by positivity at $x=0$. These are the normalized Hahn columns. CITED · The same tridiagonal comes from the shifted total Casimir of two positive discrete series with $k_1=(a+1)/2,k_2=(b+1)/2$ at excitation $L$.

## Why it works

CHECKED. The two single-factor terms contribute $x(L+b-x+1)$ and $(L-x)(a+x+1)$. The raising-lowering cross term has square $(L+b-x)(x+1)(L-x)(a+x+1)$. The alternating diagonal flips its sign. The weight is fixed at $-s$ and the spectrum is simple. The Hahn description also follows by conjugating the birth-death recurrence with the square root of its reversible weight, proportional to $\binom{a+x}x\binom{b+L-x}{L-x}$.

## Limits

The compact spin identification needs integral nonnegative parameters. Infinite direct sums are interpreted blockwise. Phases matter for coherent superpositions. I did not verify the resource bounds for the circuit.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. Open as a local recoupling simplification. Check whether a proposed two-link block conserves the magnetic sum and matches the diagonal and both hopping factors before replacing it. Mixing several excitation totals through intertwiners defeats a single-block comparison.
