---
name: A dominating vector along the unipotent radical
does: Choose a single matrix coefficient whose modulus cannot increase under any unipotent displacement.
use_when: An irreducible representation of the radical has a Levi-invariant equivalence class.
kind: decay-and-gaps
field: Unitary representation theory
status: proved
checked: CHECKED by scan author by completing the Gaussian square and tracing the stabilizer normalization by hand.
source: https://arxiv.org/pdf/2612.40494v1 Theorem 7.1 and Lemmas 7.2–7.7, pp. 29–35
found: 2026-12-26
---

## Statement

PROVED. Let $G=L\ltimes U$ be a real almost algebraic Lie group (a finite-kernel cover of an open subgroup of the real points of a linear algebraic group), with Levi factor $L$, real unipotent radical $U$ and Cartan decomposition $L=KAK$. Suppose the equivalence class of the irreducible unitary representation $\rho$ of $U$ is fixed by $L$. On some central double cover $\widetilde L$ there is an extension $\omega$ to $\widetilde L\ltimes U$ and an $\widetilde L$-smooth unit vector $v$ spanning a line invariant under the preimage of $K$, with
\[
 |\langle\omega(lu)v,v\rangle|\le|\langle\omega(l)v,v\rangle|,\qquad
 \langle\omega(a)v,v\rangle>0
\]
for all lifted $l$, $u\in U$ and $a$ in the connected Cartan lift used in $KAK$.

## Why it works

PROVED. Reduce by the connected kernel of the central character, or quotient the center if trivial. In the Heisenberg case use the metaplectic Gaussian line. At greater nilpotency class, with one-dimensional center $\mathfrak z$, take the penultimate lower central ideal $\mathfrak w$ and its centralizer $\mathfrak v$. The bracket pairs $\mathfrak u/\mathfrak v$ perfectly with $\mathfrak w/\mathfrak z$ into $\mathfrak z$. Choose an $L$-stable complement to $\mathfrak z$ in $\mathfrak w$. CITED Mackey theory gives induction from $V=\exp\mathfrak v$. Translate the inducing character to kill this complement. The perfect pairing makes that translation unique modulo $V$, so the normalized inducing class is again $L$-fixed. Recurse and tensor the resulting vector with a Gaussian on $U/V$.

CHECKED. After taking absolute values and bounding the fiber cocycle by induction, the remaining integral has factors $e^{-\pi|X-y|^2}$ and $e^{-\pi|aX|^2}$. Its ratio to the centered integral is $\exp(-\pi y^T[I-(I+a^Ta)^{-1}]y)\le1$. This also verifies the translation part at the Heisenberg base.

## Limits

The cover and chosen vector matter. This is a statement about one coefficient. The projective lifting, Mackey input, and subsequent uniform induction bounds in §8 were not independently established.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. No direct use. Compact SU(2) has trivial unipotent radical. A single coefficient also cannot bound the full transfer trace.
