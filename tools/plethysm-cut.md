---
name: Plethysm monotonicity across a vertical cut
does: Prove monotonicity under mixed row and column growth by making the highest weight multiplier even.
use_when: The desired increment is additive in hook coordinates but changes both width and height of the constituent.
kind: algebraic
field: Representation theory
status: proved
checked: Codex · checked the shape update and the two parity shifts including the empty start
source: https://hexagonmath.org/2612.09403v1 §§1–3, block action and highest weight multiplication
found: 2026-12-29
---

## Statement

PROVED · Over $\mathbb C$ let $p_{\nu,\mu}^{\lambda}$ be the Schur coefficient of $s_\lambda$ in $s_\nu\circ s_\mu$. Fix a nonempty $\mu$, $0\le d\le\mu_1$ integral, $L_i=\min(\mu_i,d)$, $R_i=(\mu_i-d)_+$ and $a=|L|$. For arbitrary partitions $\nu,\lambda$, including empty, and $j\ge0$ form $\lambda[j]$ by adjoining $j$ copies of the rows of $L$, sorting, then adding $jR$ componentwise. For even $a$ add $j$ to the first row of $\nu$, for odd $a$ adjoin $j$ unit rows, giving $\nu[j]$. Then $p_{\nu[j],\mu}^{\lambda[j]}$ is nondecreasing in $j$.

## Why it works

CHECKED · Write $h_d(\rho)$ for the first $d$ column lengths followed by the row lengths past column $d$. Adjoining rows first fills the rectangle under every positive increment of $R$, so $h_d(\lambda[j])=h_d(\lambda)+j h_d(\mu)$. Reversing the operations can fail even for $\mu=(3),d=2,\lambda=(1,1,1)$.

CITED · Super Schur–Weyl duality on $\mathbb C^{d|r}$ with $r\ge|\mu|(|\nu|+j+1)$ gives a module $Y$ for the conjugate Specht label $\mu'$ of weight $h_d(\mu)$. PROVED · In the supersymmetric algebra on $Y\otimes W$ take $W$ of pure parity $|R|\bmod2$ and dimension at least $|\nu|+j+1$. The block sign $|\mu|$ and the auxiliary sign $|R|$ leave exactly $a\bmod2$, transposing the outer label when odd. The highest line of $Y$ has parity $|R|$, so its product with the first basis vector of $W$ is an even polynomial generator. Multiplication injects joint highest weight spaces in consecutive degrees.

## Limits

The degree-one multiplier must be a non-zero-divisor. An odd generator would square to zero. I did not reprove the duality. This gives no strict gain or effective stability threshold.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) No direct use. Increasing character multiplicities without controlling amplitudes would not bound an excited trace.
- ARGUED · The broader Paget–Wildon signed plethysm monotonicity question suggests testing whether a higher-degree even highest weight element has a nonzero polynomial part. Untested.
