---
name: Signed Hankel test for mirror transfer
does: Decide whether a real simple spectrum permits exact end-to-end transfer and reconstruct the tridiagonal couplings.
use_when: Indefinite diagonal metric signs allow even as well as odd spectral spacings.
kind: construction
field: Inverse spectral theory
status: proved
checked: Codex checked the interpolation, reflection by reversing the resolvent and the first-minor obstruction.
source: https://arxiv.org/pdf/2612.36223v1 pp. 19–27, Theorems II.6 and III.4 and Example III.3
found: 2026-12-28
---

## Statement

PROVED · Given $N\ge1$, $x_0<\cdots<x_N$ real and $T>0$, seek a real tridiagonal $H$ with all neighboring entries nonzero, spectrum $\{x_s\}$, $RHR=H$ for coordinate reversal $R$, $H^TG=GH$ for diagonal signs $G$, and $e^{-iTH}e_0=e^{i\varphi}e_N$ for some real phase. Put
$$P(z)=\prod_s(z-x_s),\quad\eta_s=e^{-iT(x_s-x_0)},\quad m_k=\sum_s\eta_s x_s^k/P'(x_s),\quad D_j=\det(m_{a+b})_{0\le a,b<j}.$$
Existence is equivalent to $\eta_s\in\{-1,1\}$ for every $s$ and $D_j\ne0$ for $1\le j\le N$. Uniqueness is up to diagonal sign similarity.

## Why it works

CHECKED · Cyclicity of $e_0$ and commutation with reversal promote transfer to a scalar times reversal. Thus endpoint ratios on eigenvectors are the prescribed signs up to one common sign. The monic leading $N$-site characteristic polynomial must interpolate a common multiple of these signs. Matching leading coefficient fixes that multiple to $1/m_0$. The endpoint resolvent has residues $\eta_s/(m_0 P'(x_s))$, so regularity is necessary by the nonzero recurrence products.

Conversely $D_{N+1}\ne0$ by Vandermonde. Use the signed moments divided by $m_0$ for monic orthogonal polynomials $P_j$. Obtain diagonal coefficients from $a_j=\langle zP_j,P_j\rangle/\langle P_j,P_j\rangle$ and adjacent products $u_j=D_{j+2}D_j/D_{j+1}^2$, $D_0=1$. Lagrange interpolation gives $P_N(x_s)=\eta_s/m_0$ since $\sum_s x_s^k/P'(x_s)=0$ for $k<N$. Thus $\prod u_j=1/m_0^2$. Independently, the leading and trailing size-$N$ minors of $zI-H$ have product $\prod u_j$ modulo $P$ by the complementary minor identity. They therefore agree at all nodes and as polynomials. Reversed and forward endpoint continued fractions coincide, forcing palindromic diagonals and products.

Choose subdiagonals $b_j$ with $b_j^2=|u_j|$ and $b_{N-1-j}=\operatorname{sgn}(u_j)b_j$. A self-paired product is positive. Use reversed subdiagonals above the diagonal and propagate $G_{j+1}=\operatorname{sgn}(u_j)G_j$ from $G_0=1$. The endpoint ratios now give the required phases.

## Limits

At $T=\pi$ the spectrum $0,1,3,4$ gives signs $+,-,-,+$ and zero first moment determinant by pairwise cancellation. I did not check the later families produced by spectral surgery. A general complex chain or an arbitrary indefinite metric is outside the criterion.

## Tried on

- ARGUED · Yang–Mills (2026-12-28) — No direct use. Real-time phase agreement does not suppress a positive Euclidean spectral tail. Even a short recurrence would have to account for every sector.
