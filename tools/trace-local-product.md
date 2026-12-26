---
name: Descending coordinate fields by a finite trace
does: Trivializes a normal analytic family locally by lifting parameters to a smooth finite slice and tracing back.
use_when: A Stein target might be singular and its commutation with fiber restriction is still unknown.
kind: local-to-global
field: Complex analytic geometry
status: proved
checked: Reader checked integrality of the trace, the derivation rule and the ordered inverse flows. The geometric rigidity input for globalization was not checked.
source: §7, fixed-base deformation https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Projective-Space-Bases-of-Lagrangian-Fibrations-September-23-2026/main.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Projective-Space-Bases-of-Lagrangian-Fibrations-September-23-2026/build/source/sections/07-deformation.tex#L71-L212)
found: 2026-12-26
---

## Statement

PROVED · Let \(p:(B,b)\to(\mathbb C^s,0)\) be a holomorphic germ with \(B\) normal and irreducible. Suppose a smooth irreducible germ \(Y\) maps finitely and dominantly to \(B\), and its composite to the base is a submersion. Then \(p\) is analytically a product with its central fiber near \(b\). In particular this fiber is normal there.

PROVED · In a proper family over a small polydisc, assume this condition at every point of the central fiber \(B_0\) and \(H^1(B_0,T_{B_0})=0\). After shrinking, the product can be taken along the entire central fiber.

## Why it works

CHECKED · For the finite inclusion of local rings \(R\subset A\) of generic degree \(r\), choose coordinate derivations \(\delta_i\) upstairs with \(\delta_i(t_j)=\delta_{ij}\). On \(R\) put
\[
\partial_i(a)=r^{-1}\operatorname{Tr}_{\operatorname{Frac}A/\operatorname{Frac}R}(\delta_i(a)).
\]
Trace lies in \(R\) by integrality and normality. Its \(R\)-linearity proves Leibniz, and division by \(r\) retains the coordinate derivatives. Lift the derivations in a local embedding to vector fields preserving the defining ideal. Flow in a fixed coordinate order, starting on the central fiber. Reverse the order and negate the times for the inverse. No commutation of these fields is needed.

CITED · Local product structure makes the relative tangent sheaf flat over the base and gives the surjective tangent map to the pulled-back base tangent sheaf. Proper semicontinuity for coherent cohomology and the vanishing assumption give global lifts of the coordinate fields after shrinking. Compactness supplies common flow times.

## Limits

ARGUED · One cannot merely trace a field on a generically finite map with poles at the point in question. The application takes a complementary slice meeting the relevant fiber in an isolated point. The finite germ and equality of dimensions must be checked first. Global rigidity is an additional input.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. Integrating over a gauge fiber does not produce this finite normalized trace, and the averaging measure itself can vary with the parameter.
- Rigidity of bases of Lagrangian fibrations (2026-12-26) · PROVED application in the paper. Keep the target fixed before comparing Hodge data over different source periods.
