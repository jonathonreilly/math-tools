---
name: Two expansion centres bound a weight orbit
does: Turn the order along an incidence divisor into a lower bound for the dimension of a Borel submodule.
use_when: Two coordinate orders expose the same weight and raising operators act as multiplications.
kind: algebraic
field: Representation theory
status: proved
checked: CHECKED by Codex via the suffix of a Pascal minor and the falling-factorial determinant.
source: https://doi.org/10.5281/zenodo.25650977 §§2–5, Lemmas 1–4, pp. 4–7
found: 2026-12-26
---

## Statement

**PROVED.** In the complex ring $R=\mathbb C[x_1,x_2,x_3,y_1,y_2,y_3]/(\sum x_i y_i)$ take bidegree $(a,b)$, $a,b\ge0$, and a subspace $W$ stable under the diagonal torus and $E_{ij}=x_i\partial_{x_j}-y_j\partial_{y_i}$ for $i<j$. Let $W$ contain a nonzero weight vector $v$ with third weight $A\ge0$ (weights count $x$ minus $y$ exponents) and its swap of coordinates 1 and 2. Eliminate $x_3y_3$ to write $v=x_3^A P(x_1,x_2,y_1,y_2)$. Set $L=x_1y_1+x_2y_2$, $t=b-\operatorname{ord}_L P$. Then
$$
2\dim W\ \ge\ (t+2)\binom{A+2}{2}.
$$

## Why it works

**PROVED.** Put $p=a-A$. Replace $u_1^i u_2^{p-i}f(y)$ by $E_{13}^iE_{23}^{p-i}x_3^a f(y)$. This chart preserves $L$-order. Indeed after identifying $u$ with $x$ its coefficient map is $\sum_j (a)_{\underline{p-j}} L^j D^j/j!$ for $0\le j\le\min(p,b)$, $D=\sum_{i=1}^2\partial_{x_i}\partial_{y_i}$. On order $q$ the first lowering coefficient is $q(p+b-q+1)$, so the graded diagonal is positive. Over $\mathbb C(u_1,u_2)$ the preimage is $u_1^{\lambda_1}u_2^{\lambda_2} L^b f(X)$, $X=u_2 y_2/L$, $\deg f=t$. Swapping replaces $X$ by $1-X$.

**CHECKED.** If $f$ has $r$ terms at zero and $s$ at one, $r+s\ge t+2$. Otherwise take $r$ missing exponents $e_i$ at one and the support $d_i$ at zero, both increasing. After the last $e_i>d_i$, the nonempty suffix sees only suffix columns. Its Pascal determinant is positive by disjoint paths from $(-d_i,0)$ to $(0,e_i)$ with east and northeast steps, taking rises first. This contradicts the leading term. With $L,y_2$ fixed, $E_{12}=u_1\partial_{u_2}$, so the first $r$ iterates give a Vandermonde in $\lambda_2+j$. Multiplying by all monomials of degree at most $A$ preserves independence, using distinct third weights across degrees. Repeat with $s$ and add the bounds.

## Limits

The swap must actually lie in $W$. Positive characteristic can kill the minors. The paper further uses Hermite interpolation or four mutually unbiased bases and a Casimir comparison. I did not check the CITED degeneration from arbitrary subspaces.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. Gauge-invariant transfer vectors already have trivial gauge orbits. Test this before trying to span the missing full field space by translates.
- Uniform translate bounds for higher-rank simple groups (2026-12-26) · ARGUED, open. Test whether two orderings still control support when the chart has two independent ratios.
