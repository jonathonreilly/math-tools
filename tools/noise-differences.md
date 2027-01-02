---
name: Rectification by noise differences
does: Express a screened diagonal current as a graph Laplacian on noise-to-dissipation ratios.
use_when: A drive changes both the spectrum and the noise, and differentiating both obscures cancellation.
kind: algebraic
field: Nonequilibrium statistical mechanics
status: proved
checked: Codex checked the exact finite-network extension by direct matrix multiplication. Microscopic drift law unchecked.
source: https://arxiv.org/pdf/2612.35669v1 §§II.B–D, III.A pp. 3–5 (13)–(15), (21)–(25) and IV.A (29)
found: 2026-12-26
---

## Statement

PROVED for the two-layer linear response. CHECKED finite-network identity at each frequency and momentum. Let $U$ be a real symmetric invertible matrix, $\chi=\mathrm{diag}(\chi_j)$ complex, $I-\chi U$ invertible, $B_j$ real and $N_j=-B_j\operatorname{Im}\chi_j$. Define
$$M=(I-\chi U)^{-1},\quad V=(U^{-1}-\chi)^{-1},\quad C=M\operatorname{diag}(N_j)M^*.$$
Then
$$\operatorname{Re}\{i(CU)_{jj}\}=\sum_k |V_{jk}|^2\operatorname{Im}\chi_j\operatorname{Im}\chi_k(B_k-B_j).$$
For a passive system at one positive frequency all imaginary parts have the same sign, giving symmetric nonnegative conductances. Sum over $j$ to get zero. About a common $B$, only differences of the perturbations of $B$ appear to first order, even if $\chi$ and $U$ change.

## Why it works

CHECKED. $M=I+\chi V$, $M^*U=V^*$, hence $(CU)_{jj}=N_j\bar V_{jj}+\chi_j\sum_k|V_{jk}|^2 N_k$. Subtract the inverse matrices to get $\operatorname{Im} V_{jj}=\sum_k |V_{jk}|^2\operatorname{Im}\chi_k$. Substitution gives the displayed sign. The term with the receiving layer’s own noise is essential. For $B_1=\coth((\omega-q\cdot v)/(2T))$ and $B_2=\coth(\omega/(2T))$, the first variation is $(q\cdot v)/(2T\sinh^2(\omega/(2T)))$ at $\omega\ne0$.

## Limits

ARGUED. The algebra does not derive the shifted ratio. The microscopic expansion reported for (21) takes a constant density of states. Off-diagonal noise, dissipative couplings or a non-diagonal response need extra terms. A temperature gradient mixes momenta and cannot be inserted as a scalar $B_j$ at each momentum.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no direct use. An exact cancellation of common local fluctuations across copies could reduce a replica comparison. Test whether the interacting Wilson measure admits independent diagonal noises and a linear resolvent even at first non-Gaussian order. A connected four-point remainder with no bound kills this route.
