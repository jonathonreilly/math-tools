---
name: Smith factors from a signed return matrix
does: Reduce a signed cyclic recurrence over the integers to two boundary relations without losing torsion.
use_when: A periodic tridiagonal presentation has unit off-diagonals and a sign at the seam.
kind: algebraic
field: Signed graph critical groups
status: proved
checked: CHECKED by hand by eliminating the generators with a different starting pair and checking the invariant factors at n = 2.
source: https://arxiv.org/pdf/2612.40297v1 §2.4, Proposition 3 and Lemma 8, pp. 5–6, §4.2
found: 2026-12-26
---

## Statement

**PROVED.** Let $n\ge2$ and $\epsilon=\pm1$. Take the $2n$-cycle matrix with diagonal $3,2,\ldots,3,2$, successive entries $-1$ in both directions and closing entries $-\epsilon$. This is the hub-deleted signed Laplacian of a wheel with each rim edge subdivided once, after switching rim signs to the last edge. Spoke signs disappear on deletion. Write
\[
M=\begin{pmatrix}-1&2\\-3&5\end{pmatrix},\qquad
w_n+\sqrt3 u_n=(2+\sqrt3)^n,\quad g=\gcd(u_n,w_n-\epsilon).
\]
Integral row and column operations give $I_{2n-2}\oplus(M^n-\epsilon I)^t$. The final two Smith factors are $g$ and $2(w_n-\epsilon)/g$.

## Why it works

**CHECKED.** Introduce $x_0=\epsilon x_{2n}$ and generate the sequence from $(x_0,x_1)$ by $x_{i+1}=d_i x_i-x_{i-1}$ with $d_i$ the diagonal. Impose $(x_{2n},x_{2n+1})=\epsilon(x_0,x_1)$. Each substitution eliminates a generator with unit coefficient, including the extra $x_0$. The two-step matrix here is $A_2 A_3$ for $A_j=\left(\begin{smallmatrix}0&1\\-1&j\end{smallmatrix}\right)$, integrally conjugate to $A_3 A_2=M$. The relation rows become columns in the presentation. Now $(M-2I)^2=3I$, so $M^n=w_n I+u_n(M-2I)$. The off-diagonals recover $u_n$ by Bézout and the absolute determinant is $2(w_n-\epsilon)$. At $n=2$ the signs give $(2,6)$ and $(4,4)$ respectively. The second pair would be invisible from the order alone.

## Limits

**ARGUED.** The reversible elimination also works for a varying integer diagonal using the ordered product of the $A_j$. The Pell formula uses this particular period. A nonunit pivot may introduce hidden divisibility conditions. I did not check every parity simplification in the paper.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26).** No direct use. A sign around a one-dimensional recurrence distinguishes twists but gives no estimate on interacting four-dimensional Wilson weights. The same recurrence would be available for an abelian twist.
