---
name: A finite-block lower bound from an expanding indefinite form
does: Price growth of a two-dimensional transfer product by real minors between selected sites after imaginary regularization.
use_when: Determinant-one transfer matrices have large norms that can cancel across blocks.
kind: decay-and-gaps
field: Schrödinger operators
status: proved
checked: CHECKED here, cone formula, Cauchy–Binet and the adjacent-site case
source: https://arxiv.org/pdf/2612.36474 §6, Lemmas 6.1–6.3 and Prop 6.4, pp. 21–22 and 39–41
found: 2026-12-27
---

## Statement

PROVED. Fix $\alpha\in\mathbb R/\mathbb Z$, $t>0$, $E\in\mathbb R$. On the Haar two-torus $z=(x,y)$ let $q_j=\{x+jy+j^2\alpha\}$, $V_j=f(q_j)$ for nondecreasing Lipschitz $f$ on $[0,1]$ with secant slopes at least $a>0$ on an open interval $I\subset(0,1)$. Put $W_j=1_I(q_j)$ and $H$ the nearest-neighbor operator with hopping $t$ and diagonal $V$. Write $D_{ij}=t^{-(j-i-1)}\det(E-H_{(i,j)})$ for Dirichlet restriction strictly between sites (empty determinant one). Let $L(E)=\lim_{n\to\infty}n^{-1}\int\log\|A_{n-1}\cdots A_0\|\,dz$, $A_j=\left(\begin{smallmatrix}(E-V_j)/t&-1\\1&0\end{smallmatrix}\right)$. For $n\ge2,\eta\ge0$,
$$L(E)\ge\frac1n\int\operatorname{arsinh}\left(\frac\eta t\sqrt{\sum_{0\le i<j<n}W_iW_j |D_{ij}|^2}\right)dz-\frac{2\pi\eta}{a}.$$

## Why it works

CHECKED. Add $i\eta W_j$ to the numerator in each transfer and write $P_j$ for the first $j$ factors. For $J=\left(\begin{smallmatrix}0&i\\-i&0\end{smallmatrix}\right)$,
$$D=P_n^*JP_n-J=(2\eta/t)\sum_{j<n} W_j P_j^*e_1e_1^*P_j\ge0.$$
Minimum expansion $m$ on $v^*Jv>0$, measured by the square root of the form ratio, is supermultiplicative and at most the operator norm. The largest $k\ge0$ with $D-kJ\ge0$ is $m^2-1$. Since $\det P_n=1$, $\operatorname{tr}(JD)=\det D$, and $\det(D-kJ)=(1+k)\det D-k^2$. Its trace is nonnegative so $\log m=\operatorname{arsinh}(\sqrt{\det D}/2)$. Cauchy–Binet squares the two-row minors. Cancel $P_i$ on the right and use $A_i e_2=-e_1$ to get the regularized interval determinant. Its modulus dominates the real one since for invertible Hermitian $B$ the ratio is $|\det(I+i\eta W^{1/2}B^{-1}W^{1/2})|\ge1$. Singular $B$ is immediate.

PROVED. Multiply blocks with an additional uniform imaginary part $\delta>0$. The Dirichlet recurrence compares the norm to the normalized determinant up to $1+t^2/\delta^2$. Apply [the argument budget](phase-budget.md) to the long interval. First take the length to infinity, then $\delta$ to zero by the CITED Thouless formula and Fatou on the nonnegative block expansion. At $n=2$ the visits are independent under Haar since the map to the two phases is onto. The integral is $|I|^2\operatorname{arsinh}(\eta/t)$.

## Limits

One must beat the linear penalty. The two-site test gives positivity only when $a|I|^2>4\pi t$. I did not verify the full effective search over lengths. A Lyapunov exponent is not a Hamiltonian mass gap.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, no direct use. A scalar two-component transfer recurrence and the indefinite form identity would have to be exhibited first.
- Weak-coupling skew-shift localization with smooth periodic sampling (2026-12-27) — ARGUED, open. The minor inequality survives but the monotone phase budget does not.
