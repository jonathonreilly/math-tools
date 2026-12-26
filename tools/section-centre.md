---
name: Recovering section rings from a matrix quotient
does: Recovers two ample section rings in high degree from one surjection between tails of noncommutative section algebras.
use_when: Generic products are compositions through fixed maps and low-dimensional torsion obscures the centre.
kind: rigidity
field: Algebraic geometry
status: proved
checked: CHECKED by Codex for the cubic kernel, growth comparison and idempotent ideal argument
source: https://arxiv.org/pdf/2612.41236#page=19 (§9, Lemma 9.1 and Corollary 9.3, pp. 19–20, application §12)
found: 2026-12-26
---

## Statement

**PROVED.** Let $Y,Z$ be integral normal complex projective varieties of the same dimension $n$, each with a chosen ample line bundle denoted by $(1)$. Write $S_X(A)=\bigoplus_{m\ge N} H^0(X,A(m))$ for a positive tail. Let $Q$ be a coherent torsion-free unital algebra on $Y$ with generic fibre a nonzero full matrix algebra over $\mathbb C(Y)$. Let $B$ be a coherent algebra on $Z$ whose generic fibre is a finite direct sum of $\operatorname{Hom}(U_i,V_i)$ over $\mathbb C(Z)$, with finite-dimensional spaces and product $a_i\eta_i b_i$ for fixed $\eta_i:V_i\to U_i$. A graded algebra surjection $S_Z(B)\to S_Y(Q)$ implies $S_Z(\mathcal O_Z)\simeq S_Y(\mathcal O_Y)$ after increasing $N$.

A common graded algebra mapping onto both tails with nilpotent kernels suffices. The target $S_Y(Q)$ is graded prime, so the kernel on the $Z$ side maps to zero.

## Why it works

**CHECKED.** High twists span the generic matrix algebra. Multiplication by a nonzero homogeneous section on the target has rank $\gtrsim m^n$ in degree $m$ by multiplying one nonzero product by scalar sections. Torsion gives only $O(m^{n-1})$ and dies. Restrict $\eta_i a_i$ to $\operatorname{im}\eta_i$. This is onto the full endomorphisms by lifting and extending. Its kernel satisfies $\eta_i a_i\eta_i=0$, so every triple product there vanishes. After this quotient, the mutually annihilating factor ideals leave just one survivor by primeness and growth. A nonzero kernel section in that factor would generate, by two-sided products, the entire generic matrix space. Twisting these products up leaves only lower-dimensional cokernel, contradicting target growth.

The resulting centre on $Z$ is a nonzero ideal $I$ of scalars by integrality and normality. On $Y$ it is the whole structure sheaf. Fix a high globally generated degree $a$ on $Y$. Twisting its evaluation sequence gives surjectivity of products in degrees $a,m-a$ for large $m$. Transport gives $H^0(I(m))\subset H^0(I^2(m))$, hence $I=I^2$ by global generation. A nonzero ideal on an integral variety has full support, so Nakayama forces $I=\mathcal O_Z$.

## Limits

**CITED.** Uses Serre vanishing and Hilbert polynomial growth. Ordinary centre of the quotient by the nilpotent ideal is essential. Individual nilpotent matrices need not form an ideal. No reconstruction of small degrees is asserted. I did not check all mutations, the Barlow case or the construction of the test bundle.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. The transfer trace has no identified ample graded section algebra. A single trace does not supply the required surjection.
