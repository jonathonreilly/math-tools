---
name: A zero-free disk from the last successful separator
does: Control the logarithm of an exponential moment uniformly in the number of blocks even when successive costs share a boundary.
use_when: Costs split at random good blocks and the intervening lengths have exponential tails.
kind: multiscale
field: First-passage percolation
status: proved
checked: Conditional recurrence, fourth moment cost and ratio induction by Codex
source: https://hexagonmath.org/2612.07822v1 §8, first subsection on uniform analyticity
found: 2026-12-26
---

## Statement

PROVED in the passage-time setting. Here is the sufficient block version of the proof. Take independent finite-valued $X_0,\ldots,X_d$ with events $G_i$ reading only $X_i$, $p_i=\Pr(G_i)\ge p>0$, $G_0,G_d$ certain. On $G_j$ let $L_j$ be a real cost measurable through block $j$, $L_0=0$. On consecutive successes $i<j$, $L_j=L_i+D_{ij}$ with $D_{ij}$ measurable in $X_i,\ldots,X_j$. Suppose $|D_{ij}|\le F_{ij}$ there and $\Pr(F_{ij}>A(j-i+1)+t)\le B e^{-bt}$ for $t\ge0$, uniformly with $A,B,b>0$ and $F_{ij}\ge0$. There exist $r,C>0$ depending only on these parameters and $p$ such that on $|z|<r$, $\mathbb E e^{zL_d}$ has no zeros and its log vanishing at zero has modulus at most $Cd|z|$.

## Why it works

On successful states write $h_i(x)=\mathbb E(e^{zL_i}\mid X_i=x)$, $m_i$ its conditional average, and $\pi_{ij}=\prod_{i<k<j}(1-p_k)$. Condition on the last success before $j$ and expand $e^{zD}=1+(e^{zD}-1)$. Then $h_j=a_j+R_j$ with $a_j=\sum_{i<j}p_i\pi_{ij}m_i$, $a_0=a_1=1$. Thus $a_{j+1}=a_j+p_j(m_j-a_j)$ and $a_{d+1}=m_d$. Keeping $X_i$ in $h_i$ avoids a false independence.

CHECKED. Cauchy–Schwarz at fixed terminal block and again on the failure event bounds the $i$ contribution to $\|R_j\|_2$ by
$$|z|\|h_i\|_2 p^{-1/2}\pi_{ij}^{1/4}(\mathbb E F_{ij}^4 e^{4|z|F_{ij}})^{1/4},$$
with conditional norms on successes. The last two factors together are $\le C_0 e^{-c(j-i)}$ on a small disk. Choose $M>2C_0p^{-1/2}\sum_{k\ge1}e^{-ck/2}$ and shrink $r$ until $Mr\le1/2$ and $(1-Mr)^{-1}\le e^{c/2}$. Prior ratios within $M|z|$ of one imply $|a_i/a_j|\le e^{c(j-i)/2}$. Induct with $\|h_i\|_2\le2|a_i|$ to get $\|R_j\|_2\le M|z||a_j|$ and the next ratio. Sum the logs.

## Limits

In the paper zero-cost blue crossings give exact splitting. A rare separator with $p\to0$ loses the disk. The bound remains extensive in block count. The library's coupled regeneration argument (regenerative-zero-free) needs a meeting of two starts and controls their log ratio. Here the input is one sequence of independent blocks with a shared successful endpoint and an averaged moment bound. I did not check the continuum exploration input or the full Fourier inversion.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Open, worth a conditional test. After canceling common bulk factors between tori, seek a recurrence for residual boundary functions on independent block innovations. Check first whether a proposed successful slab erases the previous boundary state. A full-rank transfer across it rules out exact scalar regeneration. Analyticity of each extensive log alone would leave a volume loss.
