---
name: Obstructing Laurent vanishing by a surviving integer degree
does: Turns Cartier descent on a punctured completion into a contradiction with a divisor intersection number.
use_when: Exact and closed one-forms have vanishing first cohomology but a numerical degree survives localization.
kind: algebraic
field: Formal algebraic geometry in positive characteristic
status: proved
checked: Reader checked the common Cartier adjustment, the horizontal projector and the kernel of degree descent. The hypotheses on Laurent cocycles were not independently established.
source: §5, Laurent Cartier algebra and inputs https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Abundance-in-numerical-dimension-one-for-terminal-threefolds-in-positive-characteristic-September-24-2026/paper.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Abundance-in-numerical-dimension-one-for-terminal-threefolds-in-positive-characteristic-September-24-2026/build/sections/laurent.tex#L377-L534) | §6, Cartier adjustment and descent https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Abundance-in-numerical-dimension-one-for-terminal-threefolds-in-positive-characteristic-September-24-2026/paper.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Abundance-in-numerical-dimension-one-for-terminal-threefolds-in-positive-characteristic-September-24-2026/build/sections/cartier.tex#L1-L436) | §6, unit orders and degree https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Abundance-in-numerical-dimension-one-for-terminal-threefolds-in-positive-characteristic-September-24-2026/paper.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Abundance-in-numerical-dimension-one-for-terminal-threefolds-in-positive-characteristic-September-24-2026/build/sections/cartier.tex#L437-L562)
found: 2026-12-26
---

## Statement

PROVED · Use a smooth projective threefold \(V\) over an algebraically closed field of characteristic \(p>3\), an effective nonzero Cartier divisor \(D=\sum m_iD_i\) with simple normal crossing support and a very ample \(H\). Suppose \(D D_i H=0\) for each prime component. On \(|D|\) in the Zariski topology take the completed sheaf \(\widehat{\mathcal O}\) and \(\mathcal R=\widehat{\mathcal O}(*D)\), allowing finite pole bounds. Write \(B^1,Z^1,\Omega^1\) for locally exact, closed and all Laurent one-forms. The following cannot hold together.

1. Global Laurent one-forms are finite dimensional over the ground field.
2. Every Čech one-cocycle in \(B^1\) or \(Z^1\) becomes a coboundary of sections of that same sheaf after refinement.

The paper proves the contradiction for its prepared cycle. CHECKED · Only the indicated intersections, geometric setting and two cohomological properties enter this last obstruction.

## Why it works

CITED · Cartier gives the exact additive sequence \(B^1\hookrightarrow Z^1\xrightarrow{C}\Omega^1\to0\). The monomial basis with exponents below \(p\) in étale coordinates survives completion by finiteness and localization by \(1/f=f^{p-1}/f^p\) for a local equation \(f\).

PROVED · Vanishing for \(B^1\) lifts every global form through Cartier. Finite dimension makes global closed forms all forms and \(C\) bijective. For \(F=C^{-1}\), the polynomial \(F(x)-x=A x^{[p]}-x\) with \(A\) invertible extends to projective space with last coordinate \(t^p\), pulling back the hyperplane bundle to its \(p\)-th power. Hence it is finite and onto, including on the affine chart. Thus \(C-1\) is onto. Solve \(d\log g_{ij}=\alpha_j-\alpha_i\) in closed forms for any line cocycle using vanishing for \(Z^1\). Since \(d\log\) is Cartier-fixed, the defects \(C\alpha_i-\alpha_i\) agree. Subtract one global solution to remove all defects.

CHECKED · Locally the connection operators \(D_i=\partial_i+a_i\) commute and have \(D_i^p=a_i^p+\partial_i^{p-1}a_i=0\) by Cartier fixedness. The horizontal projector is the product of \(\sum_{j<p}(-x_i)^jD_i^j/j!\). Differentiation telescopes using \([D_i,x_i]=1\). Applying this projector to successive derivatives recovers the coefficients of the horizontal Taylor expansion. The horizontal line over \(\mathcal R^p\) pulls back to the given line. PROVED · To trivialize locally in the required topology, extend rank-one projectives from \(\widehat A[1/f]\) to the regular \(\widehat A\) by closing a Weil divisor. A trivializing principal neighborhood can be chosen modulo \(f\). Apply Frobenius to get the same statement for the power rings. The Laurent Picard group is therefore \(p\)-divisible.

CHECKED · Laurent units modulo completed units are the direct sum of the component order sheaves. Local prime equations remain prime since completion leaves their quotients unchanged. These integer sheaves are flasque on irreducible Zariski components. Thus every Laurent line extends and the ambiguity is generated by \(D_i\). The integer \(\sum m_i c_1(L|_{D_i})H|_{D_i}\) is independent of extension by hypothesis, but takes value \(DH^2>0\) on \(\mathcal O(H)\). A homomorphism from a \(p\)-divisible group to \(\mathbb Z\) is zero.

## Limits

ARGUED · A degree on the unlocalized Picard group alone gives no contradiction. Global adjustment needs algebraic closedness here. Formal solutions with unbounded poles do not establish the required Čech vanishing.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no use seen. Neither a Frobenius root on the observable algebra nor an integer-valued additive degree of normalized transfer weights is available.
