---
name: Triangular compression with one-way annihilation
does: Converts a fitting matrix and ordered zero products into a split injection and an explicit reverse-product defect.
use_when: The two directions of an edge cannot both be made orthogonal.
kind: algebraic
field: Noncommutative algebra
status: proved
checked: Codex · Checked the corner inverse, sizes, strict inequality and surviving vector by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Counterexample-to-Kaplanskys-Direct-Finiteness-Conjecture-in-Odd-Characteristic-September-26-2026/paper.pdf §6, triangular compression and square inverse, §§2–3 for the fit, §7 for scalar encoding
found: 2026-12-27
---

## Statement

PROVED · Let $S$ be a nonzero unital $K$-algebra and $m,t,w,d$ positive integers. Let $P_i\in S$ be idempotents and $F_{ij}=\sum_{u=1}^t\alpha_i(u)\beta_j(u)$ over $K$, with $F_{ii}=1$ and $F_{ij}P_iP_j=0$ for $i<j$. Suppose $J_i$ of size $w\times d$ and $Y_i$ of size $d\times w$ satisfy $Y_iJ_i=I_d$, $J_iY_i=P_iI_w$. Then there exist $C:S^{md}\to S^{wt}$ and $D$ in reverse, matrices on columns of right modules, with $DC=I_{md}$. If $wt<md$, this gives a square right inverse that is not a left inverse.

## Why it works

CHECKED · Put $(C_0)_{uj}=\beta_j(u)P_j$ and $(D_0)_{iu}=\alpha_i(u)P_i$. Then $D_0C_0=P+N$ with $P=\operatorname{diag}P_i$, $PN=NP=N$, $N$ strictly lower triangular. Left multiply $D_0$ by $P+\sum_{k=1}^{m-1}(-N)^k$ to make the product exactly $P$. Repeat the pair $w$ times, permute coordinates to group copies of each $i$ and compose on the input and output with the direct sums of $J_i$ and $Y_i$. This gives $C,D$. For $r=wt<md$, include the first $r$ coordinates by $\iota$, project by $\pi$. Then $(\pi D)(C\iota)=I_r$, but $Ce_{md}$ is nonzero by $DC=I$, and killed by $\pi D$. In a central corner with identity $f$, extend both factors by $(1-f)I$.

PROVED · A useful fit indexes the 600-subsets of a 1200-set, edges at intersection $<200$. No triangle can fit since $1800-3\cdot199>1200$. Over characteristic $>600$, evaluate $\prod_{k=200}^{599}(x-k)/(600-k)$ at intersection sizes. Multilinearize on Boolean vectors. The monomials of degree at most 400 give $t/m\le401(5/7)^{100}<1/100$. Only forward edge products must vanish.

## Limits

Numerical ranks alone do not supply $J_i,Y_i$. In ordinary finite matrices the strict ratio is impossible by dimension. The construction never interchanges different idempotents. I did not execute the large field construction.

PROVED · For the scalar output in §7, take any $M\ge2$ invertible in $K$ with a primitive $M$th root $\zeta$ there. Pad the pair by identity blocks to size $n=M^q\ge r$. Put $Z=(\mathbb Z/M)^q$ and use the group law $(x,y,k)(a,b,l)=(x+a,y+b,k+l+y\cdot a)$ on $Z^2\times\mathbb Z/M$. With $f=M^{-1}\sum_k\zeta^{-k}(0,0,k)$ the units are
$$
E_{uv}=(u-v,0,0)n^{-1}\sum_y\zeta^{-y\cdot v} f(0,y,0).
$$
CHECKED · Acting by $e_s\mapsto\zeta^{k+y\cdot s}e_{s+x}$ gives ordinary matrix units, and the sector is spanned by $n^2$ elements $f(x,y,0)$. This gives an injection. For $S=K[G]$ use the direct product of groups and complete by $1-f$ in both factors. Injectivity preserves the reverse defect.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, failed as a direct transfer. For self-adjoint projections, taking adjoints already reverses every zero product. For approximate triangular cancellation the inverse can cost $\sum_{k<m}\|N\|^k$, without any uniform bound from nilpotence alone.
