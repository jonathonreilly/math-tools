---
name: Two torus averages detect conditional overlap loss on SU(2)
does: Controls a Hellinger loss by four conditional commutator averages with constants independent of representation degree.
use_when: Conjugation leaves all class functions unchanged and direct differentiation costs powers of the coupling.
kind: decay-and-gaps
field: Compact groups and probability
status: conditional
checked: Codex calculated the weight-zero overlap and derived the bound. Lean checked the product ratio and scalar implications. Compact group analysis is by hand.
source: Local argument in ../work/transfer.md §6, inspired by the fixed spaces in https://github.com/lsernau/abc-lean/blob/6b1a33c1a329/src/New/Zeta/Artin/Dedekind.lean and the conditional comparison in https://raw.githubusercontent.com/nitromannitol/Vertex-Reinforced-Walk-Homogenization/main/paper/vrjp.pdf §3.2. Polynomial model in https://www.math.columbia.edu/~woit/notes10.pdf §1.
found: 2026-12-22
---

## Statement

ARGUED local synthesis. Let $p,q$ be any probability densities on $G=\mathrm{SU}(2)$ for normalized Haar measure. Put $A=\int\sqrt{pq}$ and
$$
 F(g,k)=\sqrt{p(g)q(k)}-\sqrt{q(g)p(k)} .
$$
Let $T_z=\{\mathrm{diag}(e^{it},e^{-it})\}$ and $T_x=H T_z H^{-1}$ where $H=2^{-1/2}\left(\begin{smallmatrix}1&-1\\1&1\end{smallmatrix}\right)$. Write $P_a^{(i)}$ for Haar averaging by **left multiplication** by $T_a$ in coordinate $i$ on $G^2$. Then
$$
 1-A\le 1-A^2\le E:=\sum_{i=1,2}\sum_{a=z,x}\|(I-P_a^{(i)})F\|_2^2
 \le8(1-A^2)\le16(1-A).
$$
Each such average can use commutators $[J,t]$ with $t$ uniform on that torus and $J=\left(\begin{smallmatrix}0&-1\\1&0\end{smallmatrix}\right)$.

## Why it works

CHECKED by hand using CITED compact group representation theory. Each torus average is an orthogonal projection. On homogeneous polynomials of degree $r$ the first torus has no fixed vector for odd $r$. For $r=2l$ it fixes just the line spanned by $X^lY^l$. The second fixes its rotation. The normalized overlap is the modulus of the middle coefficient of $2^{-l}(Y^2-X^2)^l$ since the monomials are orthogonal by weight. It is zero for odd $l$ and $\binom{2n}{n}/4^n\le1/2$ for $l=2n\ge2$. Thus on each nontrivial representation $P_z+P_x\le3I/2$. One proof sets $s=\|P_z f\|^2+\|P_x f\|^2$, uses the angle to get $\|(P_z+P_x)f\|^2\le3s/2$, then Cauchy–Schwarz. The compact group decomposition gives $\|f-\int f\|^2\le2\sum_a\|(I-P_a)f\|^2$.

Apply this in each variable. The two conditional means of $F$ are orthogonal because it is antisymmetric and has zero grand mean. Their squared norms sum to at most $\|F\|^2$. Hence $\|F\|^2\le2E$. Expansion gives $\|F\|^2=2(1-A^2)$. Each defect is at most $\|F\|^2$. Finally $J$ inverts both tori, so $[J,t]=t^{-2}$ is Haar on the torus.

## Limits

This argument does not require the densities to be smooth or invariant. Simultaneous conjugation in place of independent left moves leaves nonconstant invariants. In an abelian group commutators give only the identity. Unrestricted left translations still mix an abelian group. Thus any physical gain needs an estimate exploiting the commutator structure. The comparison itself is within a fixed factor of the original problem. [Kernel-checked scalar lemmas](../work/anthropic/b01/Axes.lean) and log do not include Peter–Weyl theory.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED insert E into each conditional comparison of the [slice test](slice-affinity.md). First test a pair of neighboring loops sharing the same orientation. A bound using only conjugacy or the energy of each density separately fails. The weighted sum is open.
- Spectral gaps of compact group random walks (2026-12-22) — ARGUED test discretized versions first at weights divisible by the torus mesh size. Such weights survive a discrete average, invalidating the two-line argument.
