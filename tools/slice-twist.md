---
name: Birkhoff twist in a noncanonical slice
does: Extract cubic twist directly from an ordinary return-map jet tangent to a symplectic eigenframe.
use_when: Constructing nonlinear Darboux coordinates is expensive but a return map can be differentiated on a convenient slice.
kind: computation-to-proof
field: Hamiltonian dynamics
status: proved
checked: CHECKED the conjugacy expansion, signed action convention and iteration factor.
source: https://arxiv.org/pdf/2612.37210v1 Supplement §§S3.1 and S4, pp. 39 and 42
found: 2026-12-28
---

## Statement

PROVED. At an elliptic fixed point of a real analytic symplectic map in real dimension six assume simple multipliers $\mu_j=e^{2\pi i\omega_j}$ and their conjugates, $0<\omega_j<1/2$, and $k\cdot\omega\notin\mathbb Z$ for $0<\|k\|_1\le4$, $k\in\mathbb Z^3$. Use coordinates $u=(z_1,\bar z_1,\ldots,z_3,\bar z_3)$ with linear frame $x=\sum(v_jz_j+\bar v_j\bar z_j)$, $\Omega(\Re v_j,\Im v_j)=\sigma_j/2$, $\sigma_j=\pm1$. Only this tangent normalization is required. Write the jet $\Lambda u+B(u)+C(u)+O(|u|^4)$ with diagonal $\Lambda$ and homogeneous parts of degrees two and three. For $|\alpha|=2$ set
$$(H_2)_{j,\alpha}=B_{j,\alpha}/(\Lambda^\alpha-\Lambda_j),\qquad
d_{jl}=\mu_j^{-1}[z_j z_l\bar z_l](C+DB\,H_2)_{z_j}.$$
With angles in turns and actions $2\pi\sigma_l|z_l|^2$, the twist entry is $\sigma_l\Im d_{jl}/(4\pi^2)$.

## Why it works

CHECKED. Conjugate the normal form back by $H=I+H_2+H_3+\cdots$. Degree two fixes $H_2$. Degree three gives $N_3-C-DB\,H_2=\Lambda H_3-H_3\circ\Lambda$, zero coefficientwise on resonances. Thus nonlinear chart corrections cannot change the retained terms. The phase shift in radians is $\sum_l\Im d_{jl}|z_l|^2$. For an exact symmetry return $P=Q^m$ in a consistent eigenframe with the powered eigenvalues oriented correctly, each resonant increment adds $m$ times.

## Limits

Small divisors matter for enclosures. Imaginary resonant coefficients and symmetric twist test consistency. A nonzero determinant needs a separate certificate. I did not replay numerical certificates or verify the cited KAM theorem.

## Tried on

- Yang–Mills mass gap (2026-12-28) — ARGUED. No direct use seen. A discrete elliptic return and a nonresonance hypothesis are absent in the proposed pressure estimate.
