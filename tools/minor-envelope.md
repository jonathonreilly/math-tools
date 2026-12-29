---
name: Sharp trace bound for three weighted minors
does: Replace a sum of weighted areas by a two-branch spectral function and reduce an affine choice of coefficients to quadratic tests.
use_when: A Frobenius bound discards the geometry of all two-row outcomes of one three-dimensional measurement.
kind: bound
field: Quantum information
status: proved
checked: CHECKED both branches, the gradient constraint and an attaining coordinate construction by hand. Did not verify the later determinant certificate.
source: https://github.com/diegoxfx/quantum-spin-preprints/blob/aa09278d736df9a3bc8766fed7d20906d8c2c20f/papers/bell-seven/bell-seven.pdf §7.1 (10)–(11), p. 7 and §8.1, pp. 8–9
found: 2026-12-28
---

## Statement

PROVED (upper bound). Let the complex $2\times3$ maps $L_i$ in a finite family satisfy $\sum_i L_i^*L_i\le I_3$. Let $w_i$ be their minors in order $23,31,12$. For positive semidefinite $\Psi$ with eigenvalues $A\ge B\ge C\ge0$,
\[
\left(\sum_i\sqrt{w_i^*\Psi w_i}\right)^2\le
\Theta(\Psi)=
\begin{cases}
 A+B & C(A+B)\le AB,\\
 (AB+AC+BC)^2/(4ABC)& C(A+B)>AB .
\end{cases}
\]
CHECKED here. Equality is possible for every spectrum.

PROVED (scalar optimization argument abstracted from §8.1). Let $\Psi(t)=(M_0+tM_1)^*(M_0+tM_1)$ with three columns, $M_1\ne0$, $t$ real. If for each $0\le\Omega\le I$ with $D=I-\Omega$ and $\operatorname{Tr}D+2\sqrt{\det D}=1$ there exists a possibly different $t$ satisfying $\operatorname{Tr}(\Omega\Psi(t))\le R$, then $\min_t\Theta(\Psi(t))\le R$.

## Why it works

PROVED. Diagonalize on minors by an input unitary. When $AB>0$, put $C'=\max(C,AB/(A+B))$ and $Q=\operatorname{diag}(q_1,q_2,q_3)$ with
$(q_1,q_2,q_3)=(\sqrt{BC'/A},\sqrt{AC'/B},\sqrt{AB/C'})$.
Cauchy–Binet bounds each square root by $\sqrt{\det(L_iQL_i^*)}\le\operatorname{Tr}(L_iQL_i^*)/2$. Summing and squaring gives the formula.

CHECKED attainment. The largest $q_3$ is at most $q_1+q_2$ by the choice of $C'$. For each pair $i,j$ with remaining index $k$ set $s_{ij}=(q_i+q_j-q_k)/2$. Use the two coordinate rows scaled by $\sqrt{s_{ij}/q_i}$ and $\sqrt{s_{ij}/q_j}$. The effects sum to identity and each compressed $Q$ equals $s_{ij}I_2$. When $C'>C$ the relaxed pair 12 has $s_{12}=0$, so no loss occurs. If $B=0$ the single pair 23 attains $A$ and the upper bound follows by continuity.

PROVED. Minimize $\Theta(\Psi(t)+\tau I)$ for $\tau>0$. The eigenvalues of its matrix gradient $\Omega$ are $1,1,0$ on the first branch. On the second, $1-\Omega_A=\sin^2(\alpha/2)$ for the angle opposite $1/A$ in the triangle with sides $1/A,1/B,1/C$, cyclically, using the regularized eigenvalues. The three half angles sum to $\pi/2$, giving the stated identity for $D$. The gradients agree at the join. Freeze this $\Omega$. The trace quadratic is convex and stationary at the same minimizer, so the hypothesis and Euler homogeneity bound the regularized minimum by $R+3\tau$. Coercivity follows from domination of the largest eigenvalue. Let $\tau$ tend to zero.

## Limits

CHECKED. For $\Psi=I$ the sharp value is $9/4$. The squared Frobenius bound gives $3$. The construction optimizes a single family of maps. Constraints on later outcomes can prevent attainment in a protocol. The scalar argument uses affine columns, including any fixed rows.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · No direct use seen. Try only if an exact three-column frame of boundary contractions has been identified. A fourth independent column defeats this reduction. Untested.
- Optimal local Bell discrimination (2026-12-28). ARGUED · The equality cases test whether a downstream support condition rules out equality at an earlier measurement. Open.
