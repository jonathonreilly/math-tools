---
name: Degree strata for empty real fibers
does: Turn absence of real zeros in a parameterized quartic into clopen subsets of explicit algebraic sets.
use_when: A minimum can escape to infinity and a universal assertion must be reduced to algebraic candidates.
kind: logic
field: Real algebraic geometry
status: proved
checked: Codex verified the growth substitution, closed lift and interior-minimizer argument.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Existential-universal-real-sentences-in-the-counting-hierarchy-October-4-2026/etr-counting-hierarchy.pdf §6, empty fibers, degree pieces, candidate coordinates, §3, monomial basis
found: 2026-12-26
---

## Statement

PROVED. Let $F(x,z)$ be a real polynomial nonnegative everywhere, of $z$-degree at most four, with $x\in\mathbb R^r,z\in\mathbb R^n,n\ge1$. Call $x$ good if $F(x,\cdot)$ has no zero. Put
$$H=\sum z_i^6+6uF,\quad m_x(u)=\min_z H,\quad D=5^n.$$
In the quotient by $z_i^5+u\partial_iF=0$ form $Q(x,u,T)$, the characteristic polynomial of multiplication by $H$. Set $E(x,v)=Q(x,v^{D+1},v)=\sum E_i(x)v^i$. Goodness is equivalent to $m_x(v^{D+1})>v$ for all sufficiently large positive $v$. It is relatively clopen on each piece $\deg_v E=d$ and lifts to a closed subset with closed complement *within* the zero set of
$$W_d(x,t)=(tE_d(x)-1)^2+\sum_{i>d}E_i(x)^2.$$

## Why it works

PROVED. Pure leading powers give the monomial basis with each exponent below five by degree reduction and coprime leading monomials. Evaluation at a minimizer is a left eigenvector, so $Q(x,u,m_x(u))=0$. A bounded minimum along $u\to\infty$ yields a zero by compactness, and a zero bounds the minimum. Otherwise it diverges. If still $m_x(v^{D+1})\le v$ along a sequence, divide the root equation by its highest specialized power of $u$. Lower terms are $O(1/v)$, forcing a nonzero polynomial to approach zero at infinity. The coefficient $E_D=1$ since the remaining exponents have residues less than $D$ modulo $D+1$. On a fixed degree piece a local root bound gives one common large $v$. Continuity of the minimum by local coercivity fixes the sign locally.

CHECKED extraction. For any nonempty clopen part of $\{W=0\}$ with $W\ge0$, choose odd $\ell>\deg W$, $\ell\ge3$. Let $G=\sum c_i^{\ell+1}$ in all lifted coordinates. Form characteristic polynomials of multiplication by $c_i$ modulo $c_j^\ell+w\partial_jW$. Take the coefficient of **highest nonzero power of $w$** in each. Some point of the part is a simultaneous coordinatewise root. Indeed truncate to $G\le M$ with a chosen point strictly inside. The two parts there are disjoint compact sets. Minimize $G+(\ell+1)wW$ on a closed small neighborhood of the chosen part inside that truncation, avoiding the other part. A subsequential limit as $w\to\infty$ is a zero with $G<M$ and distance zero to the chosen part. Thus eventually along that subsequence both restrictions are inactive. Divide each critical coordinate equation in characteristic-polynomial form by its leading power and pass to the limit.

## Limits

The coordinate lists include spurious tuples. Test them again. The dimension $5^n$ is a serious cost. No uniform threshold across a degree drop follows. For example $(xz-1)^2$ has an empty zero fiber exactly at $x=0$. I did not verify the counting hierarchy accounting.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Limited to finite algebraic subproblems. A polynomial obstruction involving all SU(2) quaternion boundary values could be tested after auxiliary-variable reduction. Kill the route to the full estimate if the number of variables grows with the cutoff or no uniform bound on the exponential weight's remainder is available. No direct pressure result.
