---
name: Closing a one-sided lattice comparison by an involution
does: Recovers equality of normalized generating functions from forward estimates on two paired geometries.
use_when: Only one orientation of a renormalization flow is bounded and a scalar source carries a divergent constant.
kind: comparison
field: Euclidean invariance of lattice limits
status: proved
checked: Codex checked the sign at a negative wall, reversal and cancellation of the diverging source coefficient. Did not verify the entire two-flow analysis.
source: https://hexagonmath.org/pdf/2611.00369v2 Lemma 18.3 and Theorem 18.5(b), pp. 175–176. See also §§21–22 and Theorem 26.7.
found: 2026-12-22
---

## Statement

**PROVED** Let $\rho_k(s)>0$ be a ratio of partition functions at equal spacing on two lattices. Suppose an involution takes the two lattices into one another, on a second geometry if necessary, giving $\rho'_k(Ss)=1/\rho_k(s)$. On a family $s_t=(tG,h_0)$ including $t=0$ put $H=\int h_0<0$. Suppose at each fixed $t$
\[
 \log\rho_k(s_t)\le-c_k H+o(1),\qquad
 \log\rho'_k(Ss_t)\le-c'_k H+o(1),\qquad
 \limsup_k(c_k+c'_k)\le0 .
\]
The coefficients are independent of $t$ and may diverge. Then $c_k+c'_k\to0$, $\rho_k(s_t)e^{c_k H}\to1$, and $\rho_k(s_t)/\rho_k(s_0)\to1$.

## Why it works

**CHECKED** Reversal gives $c'_k H-o(1)\le\log\rho_k(s_t)\le-c_k H+o(1)$. Since $H<0$, consistency forces $\liminf(c_k+c'_k)\ge0$. Subtract the common term before dividing the functionals. No convergence of either unnormalized partition integral is needed.

**PROVED** CP chooses a planar rotation $R$ with cosine $4/5$ and sine $3/5$, a coordinate reflection $\sigma$ conjugating $R$ to its inverse and $S=R^{-1}\sigma$. Then $S^2=1$. Both lattices fit both period lattices after clearing denominators. The wall is common in physical coordinates. Smooth periodic quadrature errors smaller than every power tolerate a polynomially growing $c_k$. Rotations by this angle in coordinate planes generate a dense subgroup since twice the cosine is rational but not integral, precluding roots of unity.

## Limits

**CHECKED** The inequalities need the same source family and the sum condition. Reversal alone allows slack, for instance $H=-1$, $c_k=c'_k=1$, $\rho_k(s_t)=e^{\sin t}$. A real-source comparison needs a further normal-family bound to reach imaginary sources.

## Tried on

- **ARGUED · Euclidean invariance in Yang–Mills (2026-12-22), untested.** A possible alternative for comparing rotated regulators. Test whether the reversed lattice and boundary data remain admissible, and whether the counterterm is independent of the probe. The $D$ and $2D$ tori themselves are not exchanged by this involution.
