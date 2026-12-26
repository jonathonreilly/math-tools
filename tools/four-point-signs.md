---
name: Orienting four local multipliers from projective data
does: Resolve pair-product inversions by one permutation, a global inversion and a sign valid for every scalar conjugate.
use_when: Rank-two character representations have indistinguishable eigenvalue orderings and Hodge types that can switch under conjugation.
kind: rigidity
field: Monodromy of abelian covers
status: proved
checked: CHECKED by Codex on the three-generator reconstruction and pure versus mixed case split.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Abelian-covers-Gale-correspondences-and-the-Hodge-conjecture-for-powers-October-6-2026/paper.pdf §4.5, four-point signatures and links within one sphere cover
found: 2026-12-26
---

## Statement

PROVED. Take two ordered quadruples $t_i,t'_i$ of nonidentity roots of unity, each with product one. Suppose $t'_it'_j\in\{t_it_j,(t_it_j)^{-1}\}$ for every $i\ne j$. Then there are $\delta,\epsilon\in\{\pm1\}$ and $\pi$ the identity or a double transposition with
\[
 t_i'=\delta\,t_{\pi(i)}^\epsilon .
\]
For each simultaneous scalar conjugate write $t_i=e^{2\pi i v_i}$, $0<v_i<1$, and $S=\sum v_i$, similarly $S'$. Assume $S=2\iff S'=2$ for every such conjugate. Then $S'-2=\delta\epsilon(S-2)$ at all of them. For an eigenspace of a cyclic sphere cover with these four active multipliers the two Hodge multiplicities are $S-1,3-S$ in a fixed convention. Thus one choice of duality aligns all orientations.

## Why it works

CHECKED. Record $A=t_1t_2,B=t_1t_3,D=t_1t_4$. Double transpositions invert any designated two entries of $(A,B,D)$, and total inversion supplies the odd patterns. Since $ABD=t_1^2$, the remaining ambiguity is one common sign. This choice is an algebraic identity and survives conjugation. Inversion sends $S$ to $4-S$. For an additional minus sign no entry can be $-1$. If $a$ angles exceed $1/2$, the changed sum is $S+2-a$. At $S=1$ at most one exceeds half, at $S=3$ at least three do. Preservation of mixedness forces $a=0,2,4$ at $S=1,2,3$ respectively.

PROVED application. For a faithful cyclic model $y^m=\prod_i(x-b_i)^{m v_i}$, infinity unbranched, forms $f(x)dx/y$ require polynomial $f$ of degree at most $S-2$. Replacing the exponents by their complements gives the other dimension. A shared simple $\mathfrak{sl}_2$ ideal makes mixedness agree because its circle component vanishes precisely for scalar action. Twists detect the active set projectively. After the fixed choice of duality the mixed circle has zero central shift and the pure circles coincide.

## Limits

Pair data alone do not preserve mixedness. For angles $(5,1,1,1)/8$ adding $1/2$ modulo one gives $(1,5,5,5)/8$, changing $S=1$ to $2$ with all pair products unchanged. Higher ranks require a separate argument. I did not check every topological lift of the twists.

## Tried on

- Hodge conjecture for abelian covers (2026-12-26). PROVED resolves a rank-two ambiguity before descending intertwiners. Test mixedness at every simultaneous conjugate.
- Yang–Mills (2026-12-26). ARGUED no direct use. Torus pair products miss the common central sign and give no estimate on noncommuting holonomies.
