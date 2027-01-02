---
name: Fourth trace by binary compressions
does: Bound the complete fourth trace of a positive residual by leaf moments and squared cross-block costs at their first separation.
use_when: A rank-one term can be removed by a trial vector but an operator norm bound loses spectral multiplicities.
kind: decay-and-gaps
field: Operator theory and lattice gauge theory
status: conditional
checked: Codex derived the operator estimate by hand. Lean 4.33.1 checked the cyclic trace algebra, tree induction and scalar four-axis budgets.
source: https://hexagonmath.org/2612.07573v1 §2, first separation idea only. New derivation here, with ../work/Tree.lean
found: 2026-12-28
---

## Statement

CHECKED — This is a separate derivation. Let $R\ge0$ be in Schatten class $S^4$ on a separable Hilbert space. Split the space by any finite binary tree of orthogonal direct sums. At an internal vertex compress $R$ to that space and write the compression as
$$M=\begin{pmatrix} A&X\\X^*&C\end{pmatrix},\qquad
h=\|AX\|_2^2+\|XC\|_2^2,\qquad k=\|X\|_4^4,$$
where subscripts denote Schatten norms. Let $H,K$ be sums of $h,k$ over internal vertices and $D$ the sum of fourth traces of the leaf compressions. Then
$$D+4H+2K\ \le\ \operatorname{Tr} R^4\ \le\ U:=D+6H+2K\ \le\ \tfrac32\operatorname{Tr} R^4.$$
If $X$ is Hilbert–Schmidt, the local contribution $6h+2k$ is at most $12\|M\|_{\rm op}^2\|X\|_2^2-10k$. This version uses only the parent norm and one orientation of each cross block if the negative term is dropped.

## Why it works

CHECKED — Square the block operator and sum squared Hilbert–Schmidt norms of its blocks. Writing $p=\operatorname{Tr} M^4$, $l=\operatorname{Tr} A^4$, $r=\operatorname{Tr} C^4$ gives
$$p-l-r=2h+2k+2\|AX+XC\|_2^2.$$
The last squared norm is between $h$ and $2h$. Its cross term is twice $\|A^{1/2}XC^{1/2}\|_2^2$, and the upper bound follows by the parallelogram law. Sum over the tree. Also $\|AX\|_2^2+k\le\|M\|_{\rm op}^2\|X\|_2^2$ by applying the first block column to $X$. The second column applied to $X^*$ gives the other term. The identities hold in finite dimensions and pass by Schatten Hölder and finite-rank approximation.

CHECKED — Suppose a sequence of refining trees has $D\to0$, with $\|M\|_{\rm op}^2\le a\,2^{-j}$ at depth $j$ and $\sum_{\text{depth }j}\|X\|_2^2\le b$. Then $\operatorname{Tr}R^4\le24ab$. A sufficient test for vanishing leaves when $R$ is Hilbert–Schmidt is that the largest leaf norm tends to zero, since $D\le\max_{\rm leaves}\|M\|_{\rm op}^2\|R\|_2^2$. Take this limit at each cutoff separately. The product bound must be uniform across cutoffs.

## Limits

CHECKED — The coefficient 12 for one orientation cannot be reduced in general. In the scalar block $A=C=1$, $X=t\in(0,1)$, the increment is $12t^2+2t^4$ and the parent norm is $1+t$. As $t\to0$ their ratio after division by $(1+t)^2t^2$ tends to 12. Conversely $R=I_n$ has no cross cost under any orthogonal split and retains leaf cost $n$. A proof that omits the leaf term fails even in dimension one.

CHECKED — [Tree.lean](../work/2026-12-25/b34/Tree.lean) and receipt cover the ordered-ring algebra with the square expansion, cyclicity and positivity as premises, the finite binary induction and final linear budgets. For complex matrices take real part of the trace on a common padded matrix algebra. The Hilbert space statements, limiting argument, logarithms and lattice identification are hand arguments. The source establishes a different logarithmic prefix bound for a dispersive kernel. No gate on Wilson data has been proved here.

## Tried on

- Yang–Mills (2026-12-28) — CHECKED conditional reduction, open estimate. On any nonzero positive compact transfer operator $T$ with $\operatorname{Tr}T^D<\infty$ take $Y=T^{D/4}$ by spectral calculus. Choose a unit trial vector $f$ with $c=\langle f,Yf\rangle>0$. Set $B=Y/c$, $h_0=Bf$ and $R=B-h_0h_0^*$. Cauchy–Schwarz in the positive form of $B$ gives $R\ge0$. Intersect the first $i+1$ eigendirections of $B$ with $h_0^\perp$ to get $\lambda_{i+1}(B)\le\lambda_i(R)$ in one-based indexing. Since $c\le\|Y\|$, with $\lambda_1(T)$ the largest eigenvalue,
$$\sum_{i\ge2}(\lambda_i(T)/\lambda_1(T))^D\le \operatorname{Tr}R^4\le U.$$
  No true vacuum eigenvector is needed. The [trial filtering test](open-slab-residual.md) can reject a proposed choice of $f$ before any partition is built. Apply to the four rectangular doublings at the very same coupling. If their costs are $U_0,\ldots,U_3$, the sufficient budget is $200(8U_0+4U_1+2U_2+U_3)\le1$. Equal costs $1/3000$ suffice, for example $ab\le1/72000$ above. For the library's stronger normalization take $c'=\langle Yf,Y(Yf)\rangle/\|Yf\|^2$ and replace $R$ by $(c/c')R$. The same argument works since $c\le c'\le\|Y\|$. See [coverage](../coverage/2026-12-25.md) for the deduction and a physical falsifier. A partial lower sum $4H+2K$ above budget rules out the chosen witness and partition. It does not rule out small pressure.
