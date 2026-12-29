---
name: Selecting one Pieri interval by differentiation
does: Factor power-sum multiplication in a normalized Hall–Littlewood basis into two bounded endpoints and orthogonal interior transitions.
use_when: A long product vanishes at every break in a run and differentiation can cancel only one zero.
kind: algebraic
field: Symmetric functions
status: proved
checked: CHECKED (Codex) by the run-end vanishing, telescoping rescaling and the degree constraint. The full orthogonality summation is taken from the paper.
source: https://github.com/Alphoenixx/preprints/blob/cd08b3e1592051bd19cf9b5c48a28e4982e893f7/preprints/An-Efficient-Quantum-Fourier-Transform-over-Finite-General-Linear-Groups-December-25-2026/paper.pdf pp. 13–16, Lemmas 3.1–3.4
found: 2026-12-28
---

## Statement

PROVED. Fix $0\le t\le1/2$, $1\le k\le L$. Use $\widehat P_\mu=(\prod_i D_{m_i})^{1/2}P_\mu$ for Hall–Littlewood $P$, multiplicities $m_i$ and $D_s=\prod_{j=1}^s(1-t^j)$. In degrees at most $L$, the coefficient of $\widehat P_\lambda$ in $p_k\widehat P_\mu$ vanishes unless $\lambda\supseteq\mu$, $|\lambda|-|\mu|=k$ and positive $a_i=\lambda'_i-\mu'_i$ form one interval $[l,r]$ (primes transpose partitions).

Write $M_i=m_i(\lambda)$, $S_i=m_i+a_i=M_i+a_{i+1}$, and $[n:j]_t=D_n/(D_j D_{n-j})$. Define
$$C^S_{M,m}(u)=\sum_{j=0}^{\min(M,S-m)}(-u)^j t^{\binom{S-m-j}{2}}[S-j:m]_t[M:j]_t$$
with $0^0=1$. For $m,M<S$ set $U^S_{M,m}=\sqrt{D_m(1-t^{S-m})/[D_M(1-t^{S-M})]}\,C^S_{M,m}(1)$. These are orthogonal matrices. The coefficient in the allowed case is
$$
\frac{A}{\sqrt{1-t^{a_l}}}\left(\prod_{i=l}^{r-1} U^{S_i}_{M_i,m_i}\right)
(-1)^{a_r-1}\sqrt{\frac{D_{m_r+a_r}}{D_{m_r}(1-t^{a_r})}},
$$
where $A=1$ for $l=1$, otherwise $\sqrt{D_{m_{l-1}}/D_{m_{l-1}-a_l}}$.

## Why it works

PROVED. With the complete and elementary generating series, $p_k=-\partial_u[z^k]H(z)E(-uz)|_{u=1}$. Two CITED Pieri rules factor this coefficient before differentiation over columns. CHECKED the terminal factor $C^S_{S,m}(u)=[S:m]_t\prod_{j=0}^{S-m-1}(t^j-u)$ vanishes for every run end. Only one can be differentiated. Interior ratios telescope as $\sqrt{(1-t^{a_{i+1}})/(1-t^{a_i})}$. For orthogonality the paper conjugates a reversal by a triangular Gaussian-binomial matrix, then makes the resulting signed involution symmetric by the displayed diagonal rescaling.

## Limits

CHECKED. Both endpoint magnitudes are at most $\sqrt2$, even for a singleton run. This bounds normalization independently of run length. The paper uses $L(L+1)/2$ intervals with cost $2L$ each for a block encoding. No general Macdonald extension follows.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED test whether a connected insertion marks a single break in a character expansion. Two separated defects with a nonzero first derivative disprove this selection rule. No such factorization is known here.
