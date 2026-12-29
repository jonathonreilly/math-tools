---
name: Transitivity from a symmetric second diagonal symbol
does: A symmetric two-point section with contact square as leading symbol generates every first jet of the contact line.
use_when: The leading form sees only one direction but the distribution it annihilates has a nondegenerate Levi form.
kind: rigidity
field: Complex contact manifolds
status: proved
checked: CHECKED by Codex for the forced cubic, differentiated signs and injectivity of the projective differential.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Contact-Fano-manifolds-and-the-LeBrun-Salamon-conjecture-September-23-2026/build/sections/jets.tex#L68-L198 (§7, diagonal expansion) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Contact-Fano-manifolds-and-the-LeBrun-Salamon-conjecture-September-23-2026/build/sections/jets.tex#L235-L349 (§7, jet criterion)
found: 2026-12-26
---

## Statement

**PROVED.** Let \(X\) be a connected compact complex contact manifold with quotient \(\theta:T_X\to L\), so in a frame \(\theta=e\alpha\) the form \(d\alpha\) is nondegenerate on \(\ker\alpha\). Suppose a symmetric holomorphic section \(B\) of \(L\boxtimes L\) vanishes to order at least two on the diagonal and has quadratic symbol \(\theta^2\) there, with displacement \(s=y-x\). Then \(H^0(X,L)\to J_x^1 L\) is onto for all \(x\), global contact fields span every tangent space, and the connected contact automorphism group acts transitively.

## Why it works

**CHECKED.** In a common frame write \(b\) for the coefficient of \(B\), \(A(u,v)=(\partial_u\alpha)_x(v)\). Swapping the two points negates the cubic and shifts the base of the quadratic. Equating the two expansions forces
\[
 b(x,x+s)=\alpha(s)^2+\alpha(s)A(s,s)+O(|s|^4).
\]
Differentiate at fixed \(y\), so \(s'=-v\). Through order two this gives
\[
 -2\alpha(s)\alpha(v)+\alpha(s)d\alpha(v,s)-\alpha(v)A(s,s).
\]
If the projective derivative of \(x\mapsto[B(x,\cdot)]\) killed \(v\), the derivative would be \(kb\). The linear term gives \(\alpha(v)=0\), then polynomial cancellation gives \(d\alpha(v,\cdot)=k\alpha\). Nondegeneracy forces \(v=0\).

**PROVED.** The section-valued map never vanishes by the quadratic symbol. Its value and its derivatives along a basis are independent. Contracting the other slot with linear functionals realizes arbitrary first jets. A contact Hamiltonian with value \(\alpha(u)\) and differential \(-d\alpha(u,\cdot)\) on the contact plane gives the desired vector \(u\). The flows have open orbits, so connectedness suffices.

## Limits

**CHECKED.** Without symmetry the cubic is free. Without the contact condition a kernel may survive even for a nonzero square. I did not check existence of \(B\) for every variety in the classification proof.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No use seen. A symmetric kernel alone carries no such contact symbol, and transitivity would not bound its second eigenvalue.
- **ARGUED · LeBrun–Salamon problem (2026-12-26).** Worked in the manuscript after extension and descent. First test the symbol on an open set of velocities, since a proper cone of velocities may not determine the quadratic form.
