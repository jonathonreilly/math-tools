---
name: Polarized CM padding and determinant extraction
does: Embed a quadratic determinant in a split Weil sixfold and remove the auxiliary slots by algebraic contractions.
use_when: Both signature counts are at most three and there is a free elliptic summand to adjust the discriminant.
kind: construction
field: Abelian varieties and Hermitian forms
status: proved
checked: CHECKED by Codex, rescaling, binary norm test, slot projection and a nonsplit counterexample.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Weil-classes-and-Hodge-classes-on-abelian-powers-October-6-2026/paper.pdf §§3.1–3.2, 8.2.1, 8.4
found: 2026-12-26
---

## Statement

PROVED. Let $E=\mathbb Q(u)$ with $u^2=-d<0$ act unitally by rational endomorphisms of a complex abelian variety $A$ of dimension $n$. Use a rational Riemann form $e$ on $H_1(A,\mathbb Q)$ satisfying $e(ax,y)=e(x,\bar a y)$. Let $h(x,y)=e(x,uy)+u e(x,y)$ have signature $(p,q)$, $p+q=n$. Suppose either $n<6$ and $p,q\le3$, or $n=6$ and $h$ is hyperbolic. For each embedding $\sigma$, the top alternating line of $H^1(A,\overline{\mathbb Q})_\sigma$ in $n$ separate slots lies in the scalar span of rational algebraic correspondence images from the cohomology of CM abelian varieties, allowing Tate twists. In the split six-dimensional case both lines are themselves algebraic over $\overline{\mathbb Q}$.

## Why it works

PROVED. If needed replace an initial Riemann form $e_0$ by $e_0+d^{-1}e_0(u-,u-)$. For $n<6$ add $3-p$ positive and $3-q$ negative CM elliptic lines by choosing the two actions. In a chosen basis the resulting determinant $\Delta$ is negative. Rescale **one added** polarization by $-1/\Delta$. The determinant is now $-1$, and clearing denominators changes it by a sixth power, a norm. For signature $(b,b)$ the split condition is $[\det h]=[(-1)^b]$ modulo norms. CITED Meyer's theorem on the underlying indefinite rational form splits off planes while $b\ge2$. CHECKED. For the last diagonal pair $(a,c)$ with $N(t)=-ac$, the vector $(t/a,1)$ has norm zero.

PROVED input in §§4–8, following Markman's approach. The rational plane consisting over the splitting field of the two determinants is algebraic at every split sixfold period. Pull back by addition from six copies, and on each project to $H^1$ by interpolation in $[2]^*$ with eigenvalues $2^j$ in degree $j$. Only permutations using each slot once survive, with exterior signs. Project to successive blocks $A,C_1,\ldots,C_{6-n}$ and contract each $C_i$ line with its opposite CM line using the inverse polarization. This preserves supply and leaves a nonzero determinant on $A$.

## Limits

CHECKED. At rank six there is no spare coefficient. Over $\mathbb Q(i)$ the matrix $\mathrm{diag}(1,1,1,-1,-1,-3)$ has the required signature but $3$ is not a norm. In a primitive equation $x^2+y^2=3z^2$, reduction modulo three forces all three divisible by three. Supply for $p\ne q$ cannot imply that the determinant is already a Hodge class. I did not reprove the sixfold input or its extension across all periods.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No use seen. The rescaling changes a polarization on an auxiliary variety. Wilson auxiliary integrations would have to preserve the original marginal and a uniform norm.
- Hodge conjecture for Weil classes (2026-12-26). ARGUED. A split theorem in rank eight would allow the same construction for signatures bounded by four below rank eight. The free line disappears at full rank. This route needs that new theorem.
