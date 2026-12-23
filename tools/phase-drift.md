---
name: Recovering pair products from logarithmic phase drift
does: Recover finite complex amplitudes up to global phase from a shrinking single-point intensity record.
use_when: Off-diagonal frequencies separate but all diagonal frequencies coincide.
kind: rigidity
field: Dispersive equations and phase retrieval
status: proved
checked: Codex rederived frequency separation, block averaging and the two dilation inversion
source: https://hexagonmath.org/2612.05940v1 §§7–8, Theorem 8.1, multiple-corner case
found: 2026-12-22
---

## Statement

PROVED inversion step. Suppose $s>0$, $1,c,s$ are rationally independent, $t_n=s/(4\pi n)$, $S_j=\sin(\pi(c-j))/(\pi(c-j))$. For unknown finitely supported complex amplitudes on the integers with at least two occupied sites, observe
$$
Y_n=\sum_{j,k}\alpha_j\overline{\alpha_k}S_jS_k\,t_n^{-i\eta_{jk}}e^{2\pi i n\omega_{jk}}+o(1),\quad
\eta_{jk}=(|\alpha_j|^2-|\alpha_k|^2)/2,\quad
\omega_{jk}=(k-j)(c-(j+k)/2)/s .
$$
The tail determines the amplitudes modulo one phase. CITED in the paper for the flow input is Banica–Vega. Sections 7–8 derive the record for flip probability divided by $\pi s/n$.

## Why it works

CHECKED. Equality of two off-diagonal frequencies modulo one fixes both difference and sum of the indices by independence. None equals zero. Average against the negative frequency over $[N,N+\lfloor\sqrt N\rfloor)$. The log phase freezes uniformly and each unwanted geometric average vanishes. Divide by $S_jS_k\ne0$. The resulting $H_N$ tends in modulus to $b=|\alpha_j\alpha_k|$. For occupied pairs $H_{rN}/H_N\to r^{i\eta}$ for $r=2,3$. Two possible values of $\eta$ would give a rational ratio of $\log2,\log3$, impossible by prime factorization. Thus $|\alpha_j|^2=\eta+\sqrt{\eta^2+b^2}$. Undo the drift to get the product, then fix one phase.

## Limits

No uniform stability for near collisions or tiny sinc factors. A single occupied site needs the next asymptotic coefficient. I did not verify the underlying nonlinear evolution or numerical simulations.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED. No direct use seen. A positive Euclidean time transfer has real decay and lacks the separated oscillations. Substituting decay factors into the block average destroys the extraction.
