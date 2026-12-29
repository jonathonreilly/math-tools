---
name: Multiplicity growth from a degree and a single weight
does: Turn C independent highest-weight vectors in one polynomial degree into explicit lower bounds at every multiple.
use_when: Multiplication preserves highest weights but many products could collide.
kind: counting
field: Representation theory
status: proved
checked: Codex rederived the projection, monotonicity and half-open simplex count by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Foulkes-Conjecture-for-the-Sixth-Symmetric-Power-September-25-2026/main.pdf §4 power certificate and §5 transport
found: 2026-12-28
---

## Statement

**PROVED** for the sixth plethysm in §4. **CHECKED** in the following generality by the same argument. Let \(S=\mathbb C[X_1,\ldots,X_N]\) carry a degree-preserving polynomial action of \(\mathrm{GL}_m\) by algebra automorphisms. Write \(Q_d(\lambda)\) for the dimension in degree \(d\) of the weight-\(\lambda\) space fixed by upper unitriangular matrices. If \(Q_d(\lambda)\ge C\ge1\) for integers \(d,C>0\), set \(z=\min\{j\ge0:\binom{d+j}j\ge C\}\). For every integer \(k\ge1\),
\[
 Q_{kd}(k\lambda)\ \ge\
 \binom{k+z}z+(C-1-z)\binom{k+z-1}z .
\]
One may lower \(z\) to any nonnegative integer, as in the paper's cap of 18. If \(Q_e(\nu)>0\), the same lower bound holds at \((kd+e,k\lambda+\nu)\).

## Why it works

Row reduce \(C\) polynomials for a multiplicative monomial order. The set \(D\) of leading exponents has size \(C\). For every distinct sum in \(kD\) take one product. Leading terms prove independence, and weights add. A single further nonzero polynomial transports all products injectively. If \(h=\dim\operatorname{aff}D\), a nonzero minor gives an injective projection to \(h\) coordinates. Nonnegativity and degree imply \(C\le\binom{d+h}h\).

**CITED and reproved** in §4. Triangulate the hull using all points. Assign an average to the simplex entered by moving infinitesimally toward a generic interior point. A simplex imposing \(e\) strictly positive barycentric coordinates contributes \(\binom{k-e+h}h\) sums for \(k\ge e\). They are disjoint by assignment. Exactly one simplex has \(e=0\). At \(k=1\) the rule counts all \(C\) vertices, so exactly \(C-h-1\) simplices have \(e=1\). Keep these two contributions. The difference between the resulting bounds at \(j+1\) and \(j\), divided by \(\binom{k+j-1}j\), is \((k-1)(C-j-1)/(j+1)\ge0\) for \(j<h\). This justifies replacing unknown \(h\) by \(z\).

## Limits

**CHECKED.** At \(C=1\) this gives only persistence. Relations in a quotient can destroy distinct leading products. One needs a suitable multiplicative valuation or a new proof there. I did not replay the paper's finite comparisons.

## Tried on

- **Foulkes conjecture (2026-12-28), open beyond the reported cases.** Compare the lower bound to a signed-strip upper bound for the opposite plethysm. A first failure is a weight with no decomposition into an amplified weight and an occurring remainder.
- **Yang–Mills (2026-12-28), no direct use.** Growth of multiplicity makes a trace upper bound harder. A diagnostic would require products of many distinct low-energy states to stay low in energy, which highest weight alone cannot imply.
