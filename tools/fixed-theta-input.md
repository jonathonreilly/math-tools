---
name: Nonzero mixed periods by refactoring a fixed theta input
does: Preserve a positive self-pairing while replacing two multiplicity lines by two different prescribed sign types.
use_when: Endpoint factorizations have incompatible denominators but the combined period data vary on a fixed compact space.
kind: construction
field: Theta functions on unitary ball quotients
status: proved
checked: CHECKED by Codex on sparse isolation, double alternation, approximation and the order of level choices.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-rational-Hodge-conjecture-for-CM-abelian-varieties-October-6-2026/paper.pdf §§4.1–4.7, especially §§4.5–4.7 and §7
found: 2026-12-26
---

## Statement

PROVED. Let $E/F$ be Galois CM over its real part with $E/\mathbb Q$ Galois, $[F:\mathbb Q]\ge2$. Choose one embedding $\tau$ per conjugate pair, including $\mu=1$. Take $V/E$ Hermitian of dimension three, signature $(2,1)$ at $\mu$ and positive definite elsewhere. Let $d_i$ be odd signs on the embeddings (opposite on conjugates), all positive at $\mu$, with $d_1+d_2=d_3+d_4$. Choose imaginary $\delta\in E^\times$, $\tau(\delta)=it_\tau$. A line of type $d_i$ has Hermitian coefficient of sign $-d_i(\tau)\operatorname{sgn}t_\tau$.

For $W=W_1\perp W_2$ of the first types there is a rational orthogonal splitting $W_3\perp W_4$ of the second types and projected theta one-forms $\theta_i$ for these lines on a common compact torsion-free principal quotient $X$ of the negative-line ball of $V$ such that
\[
 \int_X\theta_1\wedge\theta_2\wedge\overline{\theta_3\wedge\theta_4}\ne0 .
\]
The total degree-two pairing can be taken arbitrarily close to its nonzero self-pairing on a fixed quotient **before** passing to the cover for the individual factors.

## Why it works

PROVED construction. For a line or plane $P$ take the symplectic form $\operatorname{Tr}_{E/F}(\delta h_V\otimes h_P)$ on $V\otimes_E P$ by restriction of scalars. On the ball write $L$ for the negative line, $Q=V_\mu/L$. Use the positive Lagrangian with active pieces $L\otimes P_\mu,Q^*\otimes P_\mu^*$. At other places use the conjugate embedding for each positive label and the original for a negative one. In symplectic graph coordinates $(Z,I)$ take the homogeneous Taylor coefficients in $z$ of
\[
 e^{(\pi/2)\sum_\tau z_\tau^t(\Im Z_\tau)^{-1}z_\tau}
 \sum_{x\in F^{3\dim_E P}}\phi(x)
 e^{\pi i\sum_\tau(x_\tau^t Z_\tau x_\tau+2x_\tau^t z_\tau)}
\]
with finite adelic Schwartz input $\phi$. CITED Weil covariance and unitary splittings underlie descent. The half determinant supplies $L^{\dim_E P}$ up to a constant line. Project the first coefficient for a line to the active dual piece, yielding a one-form. For a plane project the second coefficient there and send $(a\otimes u)(b\otimes v)$ to $(a\wedge b)\otimes(u\wedge v)$.

CHECKED. Taking the characteristic function of $x_0+k\widehat{\mathcal O}_F^3$ isolates a nonzero lattice vector in the first derivative. Other terms have norms at least $k\|m\|/2$ for nonzero lattice shifts $m$ and large $k$, so Gaussian tails vanish. These limits span, hence finitely many actual gradients suffice in the finite-dimensional fiber. Pick independent projected values. Double alternation kills both pure second coefficients, retaining the product of first derivatives with coefficient one.

Freeze the combined input in rational coordinates. Locally relabel compact-place lines, approximate the desired first vectors simultaneously by a single $E$-vector and take its orthogonal complement. The total active space stays fixed. Uniform Gaussian domination on finitely many lifted charts gives continuity, hence nonzero pairing with the initial form. Only now change rational coordinates at each endpoint and expand the compactly supported locally constant input into finitely many product cosets. Passage to a common cover multiplies the integral by its degree.

## Limits

No congruence level uniform in the isolating sequence is needed. There is no control on the number of product terms or individual pairings. Intermediate completed tensors need only be smooth. I did not verify metaplectic descent or the separate arithmetic identification of the one-forms.

## Tried on

- Yang–Mills (2026-12-26). ARGUED a useful test is to keep the same slab measure while moving a gluing between two copies. Nonzero overlap is insufficient. A fixed loss per independent patch drives normalized overlap to zero. The compactness proof gives no uniform modulus as the cutoff changes.
- Hodge conjecture (2026-12-26). PROVED application to CM switches with the additional arithmetic source calculation. For higher wedges test first that the alternating projection kills every term with a repeated multiplicity line.
