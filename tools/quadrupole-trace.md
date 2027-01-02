---
name: Removing a scalar emission correction by a transition virial identity
does: Absorb a kinetic insertion into the trace of a quadrupole transition tensor.
use_when: A central power-law potential links a scalar correction to a dilation commutator.
kind: algebraic
field: Nonrelativistic scattering
status: proved
checked: Codex obtained the off-diagonal identity by dilation and checked the coefficient of the trace. No continuum boundary-term analysis.
source: https://arxiv.org/pdf/2612.35634v1 §4.2 (4.19)–(4.22), (4.37)–(4.40), Appendix A.1
found: 2026-12-26
---

## Statement

PROVED in the Coulomb calculation. In units $\hbar=1$, write $H=p^2/(2\mu)+V$, $p=-i\nabla$, $\mu>0$, $V=c/|r|$. For orthogonal initial and final stationary states with $\omega=E_i-E_f>0$, put $Q_{ab}=\langle f|r_a\partial_b|i\rangle$, $K=\langle f|p^2|i\rangle$. Assume all commutators used below have their stationary-state matrix elements with no boundary terms. Then
$$Q_{ab}=Q_{ba},\qquad K=-2\mu\omega\operatorname{tr}Q.$$
Thus the scalar amplitude term $q_a q_b Q_{ab}/\omega+\eta K/(2\mu)$ uses just the contraction $(q_a q_b/\omega-\eta\omega\delta_{ab})Q_{ab}$, with repeated indices summed.

## Why it works

CHECKED independently of the source's hypergeometric evaluation. The antisymmetric part is proportional to angular momentum, which commutes with $H$ and cannot connect the distinct energies. Write $D=r\cdot\nabla$, $T=p^2/(2\mu)$. Then $[H,D]=2T-r\cdot\nabla V=2T+V$. Between the two states $T+V$ vanishes, leaving $K/(2\mu)=-\omega\langle D\rangle$. More generally $r\cdot\nabla V=\alpha V$ gives $-\omega\langle D\rangle=(2+\alpha)\langle T\rangle$ under the same domain hypotheses.

## Limits

ARGUED. A screened potential leaves an extra matrix element. The division fails for degree $-2$. Generalized scattering states require a regulator or distributional justification. The paper neglects recoil in identifying the emitted frequency with the energy difference. No claim here about the full cross sections.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no direct use. Wilson weights lack exact dilation homogeneity. Test a scale Ward identity for an independent anomaly insertion before trying to eliminate a scalar.
