---
name: Polynomial correctors for the zero atom of energy
does: Identifies the minimum surviving energy of a slow coordinate from fixed-degree microscopic moments.
use_when: A correction vanishes in norm yet changes the limiting Dirichlet form.
kind: multiscale
field: Homogenization of reversible dynamics
status: proved
checked: Codex checked the spectral identities, approximation norm and order of limits by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Functional-universality-of-critical-SK-autocorrelations-October-5-2026/critical-sk-autocorrelations.pdf §6, microscopic moment measure, (32)–(33), (38)–(39)
found: 2026-12-22
---

## Statement

**PROVED** in a stronger cylinder construction in the paper. **CHECKED** scalar core. Let $H_n\ge0$ be self-adjoint matrices, $Y_n$ vectors with spectral measures $\nu_n$, and $d\omega_n=\lambda\,d\nu_n$. Suppose all nonnegative integer moments of $\omega_n$ converge to those of a finite measure $\omega$ on $[0,\infty)$, with polynomials dense in $L^2((1+\lambda)\omega+\delta_0)$. For any $T_n\to\infty$ and fixed polynomial $Q(0)=1$, put $f_{n,Q}=Q(H_n)Y_n/\sqrt{T_n}$. Then
\[
 \|f_{n,Q}-Y_n/\sqrt{T_n}\|\to0,\quad
 T_n\langle f_{n,Q},H_n f_{n,Q}\rangle\to\int Q^2d\omega.
\]
The infimum of the latter limits is $\omega(\{0\})$. One can approach it with $Q_j(0)=1$ while $\lim_j\lim_n\|H_n Q_j(H_n)Y_n\|^2=0$.

## Why it works

**CHECKED.** The correction norm squared is $T_n^{-1}\int (Q-1)^2/\lambda\,d\omega_n$ with a polynomial quotient vanishing at zero. Approximate the indicator of zero in the specified space. The extra atom allows normalization by $Q_j(0)$, the weight $\lambda$ controls the squared generator norm. The source inserts these corrections multiplied by each macroscopic partial derivative. For the lower bound it tests against corrected slopes. A second fixed polynomial approximates the first in the limiting energy norm, so one can send the smoothing scale to zero without growing the contraction degree with $n$.

## Limits

The infimum here is among fixed polynomial corrections. The paper additionally proves positivity and a lower bound against general sequences via compactness of observed gradients and mixed moment factorization. I did not check all those estimates. The atom can be zero. It arises after taking the limit, even though every finite energy measure assigns zero mass to zero.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22) · untested.** Try fixed-degree polynomials in a positive physical transfer generator on a centered invariant field. Test moment scaling first. A vanishing corrected energy with a nonvanishing norm would challenge a proposed gap. Positivity within this class cannot certify all fields.
- **ARGUED · Critical dynamics (2026-12-22) · open.** For the dynamic scaling limit of critical lattice Ising, test whether energy moments factor from the coarse field before seeking a universal kinetic coefficient.
