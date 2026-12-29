---
name: Prescribing a determinant two orders ahead
does: Extend a compatible second-order pair of logarithmic vector fields to a holomorphic frame off a negative curve.
use_when: Both leading columns vanish at marked points and a determinant condition becomes solvable by changing a previous coefficient.
kind: local-to-global
field: Complex surface singularities
status: proved
checked: Codex checked the order shifts, skew residue, cubic correction and the first unobstructed tail by hand.
source: https://github.com/openai/math/blob/25d68c071b/preprints/A-singular-normal-affine-surface-with-free-tangent-sheaf-September-23-2026/paper.pdf §4 higher orders and §5 holomorphic lifting, with initial data in §§2–3
found: 2026-12-26
---

## Statement

**PROVED** (continuation step, stated with its starting data). Let $C$ be a smooth compact connected complex curve, $L$ positive with $L^4=K_C$. In split coordinates on $L^{-1}$ take $t^4$ to correspond to $dz$, $E=t\partial_t$, $\sigma=t^{-5}dt\wedge dz$. Cover $C$ by disjoint marked disks and their puncture complement. Assume the following.

* A row $r$ of two sections of $L$ has reduced nonempty common zero divisor $Z$ at the disk centres. Its derivative rows there span $\mathbb C^2$ in local frames. Evaluation of $H^0(C,L^k)$ on $Z$ is onto for $3\le k\le7$.
* The overlap identifications are split changes modified by flows of orders 1 and 2 preserving $\sigma$, acting by $\exp(\operatorname{ad} D)$ for $D=t^k(bE+h\partial_z)$. On each chart the two fields $t(A_i E+B_i\partial_z)$ match through row index 2, where $A=\sum A_jt^j,\ B=\sum B_jt^j$, $A_0=r,\ B_0=0$, $B_1$ nonzero at each centre and $A\wedge B=t^2\bmod t^3$.

Allow global corrections of $A_2$. There are further such flows through order 7 (allowed to change $\sigma$) and compatible fields modulo $I^9\mathcal F$, where $I$ is the curve ideal and $\mathcal F=T_Y(-\log C)$ denotes vector fields tangent to $C$ on the realized neighborhood. After shrinking, the jets lift to fields with ordinary wedge $t^5$ times a unit. Thus they frame the punctured neighborhood.

## Why it works

**PROVED.** Transport the target $G\sigma^{-1}$ as a bivector, with $G_0=1,G_1=G_2=0$. After step $k-1$, $G$ matches through order $k-1$ while $A\wedge B=t^2G$ holds only through that same order. For $k=3,\ldots,7$ solve
\[
 r\wedge B_k=G_{k-2}-\sum_{a=1}^{k-1} A_a\wedge B_{k-a}.
\]
Changing $A_{k-1}$ by a global $L^k$ row changes the right side at $Z$ arbitrarily via $B_1$ and leaves previous equations intact. Divide out the simple zeros. On overlaps, target compatibility forces the horizontal difference parallel to $r$, removable by $-khr$. Take $b=h'$ at 3 and zero later.

**CHECKED.** At 3 add $\lambda/z$ to $h$ and $3\lambda r/z$ to the disk row $B_3$. The vertical change $\lambda(r'/z+2r/z^2)$ has residue $3\lambda r'(0)$, enough to cancel both $H^1(K_C)$ tests. Later $H^1(L^{k+1})=0$. For the new target coefficient $G_k$ the divergence is $t^k((k-4)b+h')$. At 4 the obstruction pairs with constants by residues of $dh$, zero. Later $H^1(L^k)=0$. This finishes the induction without imposing the equation involving $G_k$ too soon.

**CITED + CHECKED.** Cartan vanishing solves the chart problems. After Grauert contraction, the graded pieces of $I^n\mathcal F$ are extensions of $L^{n-4}$ by $L^n$. Their dual tests have powers $8-n,4-n$, strictly negative from $n=9$. At 8 a constant survives. For $J$ the pullback of the point ideal, $I^a\subset J\subset I$ for some $a$. The transition from $J^{ar}$ to $J^r$ factors through $I^{ar}$, giving zero on the tail's first cohomology. Formal functions, coherence and Stein shrinking give actual lifts. Their wedge changes only from logarithmic order 10.

## Limits

Starting at order two is substantial. In 048 the genus is 21 and $\deg L=10$. **CHECKED.** For the paper's residues the symmetric sum is a sum of residues of global canonical products. The skew coefficient is $(1/12)\sum_j(W_j-1)=-90/12=-3\deg L/4$, matching the outside contribution. The local adjunction sign is checked in [trace-residues](trace-residues.md). I did not audit the analytic contraction theorems or the global geometric construction. A prescribed rigid neighborhood need not admit the required flow changes.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED.** No direct use. Finite jets lift here by actual vanishing past degree eight. An analogous Wilson expansion needs estimates on its entire remainder.
