---
name: Joint completion for a quartic fermion source
does: Pays a mixed commutator cost with the negative one-particle term from a cubic anticommutator.
use_when: One positive quadratic budget must absorb both a current and a four-creation source with different energy denominators.
kind: algebraic
field: Fermionic many-body theory
status: proved
checked: Codex rederived the normal ordering and cross terms for real coefficients and checked a single occupied mode.
source: https://arxiv.org/pdf/2612.34140 Appendix B Lemma B.4 pp. 53–55, especially equation (53)
found: 2026-12-22
---

## Statement

PROVED — The following finite form leaves the current square intact. Let \(c_i,c_i^\dagger\) on a finite fermion Fock space obey \(\{c_i,c_j^\dagger\}=\delta_{ij}I,\ \{c_i,c_j\}=0\). Take \(0<f_i\le r e_i\) with \(e_i>0,\ r\ge1\), a real alternating four-tensor \(T\), and
\[
 R_{ijkl}=\frac{T_{ijkl}}{f_i+f_j+f_k+f_l},\qquad
 Q=\tfrac1{24}\sum T_{ijkl}c_i^\dagger c_j^\dagger c_k^\dagger c_l^\dagger.
\]
Define \(H_i,P_{ij},C_{ijk}\) by fixing the indicated initial indices of \(R\), summing over the remaining \(m=3,2,1\) indices against the corresponding ordered creators and dividing by \(m!\). Let \(D_i=\sum_{j\in B_i}c_j^\dagger F_{ij}\), with \(F_{ij}=0\) off \(B_i\). Assume \(M_{ijk}=[F_{ij},c_k]\) satisfies \(\{c_l,M_{ijk}\}=s_{ijkl}I\) for real scalars \(s_{ijkl}\). All sums without restrictions run over all modes. For a vector \(x\), put
\[
 V=\tfrac16\sum_{ijkl} f_i|R_{ijkl}|^2,\quad
 C_x=\sum_{ij} f_i\|P_{ij}^\dagger x\|^2,\quad
 B_x=\tfrac12\sum_{ijk} f_i\|C_{ijk}^\dagger x\|^2.
\]
For \(\alpha,\beta>0\) define
\[
 u_i=\alpha\sum_k\left\|\sum_j M_{ijk}^\dagger c_j x\right\|^2
 +\tfrac12\sum_{kl}\left\|\sum_j s_{ijkl}c_jx\right\|^2
 +\beta\sum_j\|F_{ij}x\|^2
 +\tfrac1{2\beta}\sum_{j\in B_i,k,l}|R_{ijkl}|^2\|x\|^2 .
\]
Then
\[
 \sum_i e_i\big(\|(c_i+D_i)x\|^2+\|D_i^\dagger x\|^2\big)+2\Re\langle x,Qx\rangle
 \ge-rV\|x\|^2-(r+\alpha^{-1}+\beta^{-1})C_x
 +(r-1)B_x-\sum_i f_i u_i .
\]
The source drops the nonnegative last blocking credit \((r-1)B_x\) and allows a support restriction in the first sum of \(u_i\).

## Why it works

CHECKED — Insert \(U_i=f_iH_i/e_i\) beside \(D_i\) in both squared norms. The cross term with \(c_i\) is exact since \(\sum_i f_i c_i^\dagger H_i=Q\) by averaging over the four identical positions. The two hard squares cost at most \(r\sum_i f_i\langle x,\{H_i,H_i^\dagger\}x\rangle=r(V\|x\|^2+C_x-B_x)\). To see the signs, move three annihilators across the cubic. The uncontracted term cancels by odd parity. For three, two and one contractions the signs are \(+,-,+\), with coefficients \(1/6,1/2,1\) when the remaining creators are grouped into \(C,P\).

The cross term with \(D_i\) involves \(D_i H_i^\dagger+H_i^\dagger D_i\). Open it as
\[
 \sum_j\left(c_j^\dagger[F_{ij},H_i^\dagger]+P_{ij}^\dagger F_{ij}\right),\qquad
 [F_{ij},H_i^\dagger]=\sum_k M_{ijk}P_{ik}^\dagger+\tfrac12\sum_{kl}s_{ijkl}C_{ikl}^\dagger .
\]
Indeed in a word \(c_m c_l c_k\), the commutator hits each position once. Moving the hit to the left produces three equal single-hit terms and three scalar contractions after antisymmetrization. Pair the first group by Young's inequality with weight \(\alpha\), the second with weight one, and the \(F\) group with weight \(\beta\). Pair normal ordering gives \(\|P_{ij}x\|^2\le\|P_{ij}^\dagger x\|^2+\tfrac12\sum_{kl}|R_{ijkl}|^2\|x\|^2\). The scalar contraction group costs exactly one copy of \(B_x\), paid by the retained negative term. Expanding the nonnegative augmented square now gives the claim.

## Limits

For a single cubic with coefficient one on three distinct modes, the anticommutator equals the projector onto zero or three occupations there. On one occupied mode its constant one is cancelled by the negative term. Discarding this cancellation prematurely loses the mixed estimate. The displayed pairing assumes real scalar contractions. Complex ones require conjugation in the regrouping. I did not check the estimates on sums of the currents in the volume limit.

## Tried on

- Yang–Mills (2026-12-22) — No direct use on pure Wilson links. The negative term comes from canonical anticommutation. A bosonic current or a commuting plaquette product has no such identity. Test the cubic anticommutator before considering an auxiliary fermion construction.
