---
name: Projecting a twisted trace by conjugation
does: Erase all nontrivial sectors of a symmetry subgroup from a twisted trace exactly.
use_when: A rotation normalizes several commuting symmetries and the neutral projection appears expensive.
kind: decay-and-gaps
field: Automorphic representation theory
status: proved
checked: CHECKED by Codex using character orbits and a three-cycle counterexample
source: https://arxiv.org/pdf/2612.41393 · §18.1 Lemma 18.1 and Proposition 18.2, pp. 29–30
found: 2026-12-26
---

## Statement

**PROVED** in Lemma 18.1 for triality on a multiplicity space. **CHECKED** general form. Let a finite abelian group $D$ act unitarily by $U$ on a Hilbert space, let $R$ be unitary with $R U_d R^{-1}=U_{\theta d}$ for an automorphism $\theta$, and let $Y$ be trace class commuting with every $U_d$. Put $B=(1-\theta)D$ in additive notation, $P_B=|B|^{-1}\sum_{b\in B}U_b$. Then
$$\operatorname{Tr}(YR)=\operatorname{Tr}(P_B YR),\qquad
|\operatorname{Tr}(YR)|\le\operatorname{Tr}(P_BY)\quad(Y\ge0).$$
If $D$ has exponent two and $1+\theta+\theta^2=0$ then $B=D$. For $Y=I$ in finite dimension the bound is the dimension of the invariant space.

## Why it works

**CHECKED.** Conjugate $YR$ by $U_d$ and obtain $U_{d-\theta d}YR$. Average, then use the trace norm of the positive compression. Equivalently $R$ moves distinct character spaces off the diagonal unless the character is fixed, precisely when it annihilates $B$. In the exponent-two case $(1-\theta)\theta=1$. **CITED** Whittaker and spherical normalizations give genuine operators in the paper, so no projective phase survives.

## Limits

This is an identity for a trace containing $R$. An ordinary trace also counts moving orbits. The absolute bound points from the twisted trace to a **lower** bound on invariant mass. I did not verify global automorphic multiplicities.

## Tried on

- **CHECKED · Yang–Mills (2026-12-26), partial filter only.** On a cubic spatial torus suppose center flips act by $D=\mathbb F_2^3$ and cycling axes acts by $\theta$. Then $B$ is the even-parity plane. Both electric labels $000$ and $111$ survive. Insert $(I+U_{100})/2$ to kill $111$ in this twisted trace. This still need not estimate the untwisted neutral trace, since three neutral degenerate modes cycled by $R$ have zero twisted trace. See the transfer test for the exact missing term.
