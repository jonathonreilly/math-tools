---
name: Forcing diagonal growth by shifted tripling
does: Turn discrete concavity and one long secant bound into a power law with no differentiability assumptions.
use_when: A symmetric two-length profile has a cheap comparison only at a much larger second length.
kind: bound
field: Discrete inequalities
status: proved
checked: CHECKED by Codex — derived the sharper finite product and isolated the only tripling instances needed.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Matrix-Multiplication-Nine-Fourths-October-2-2026/paper.pdf §5, diagonal growth lemma
found: 2026-12-26
---

## Statement

**PROVED.** Let \(P:\mathbb N_{>0}^2\to(0,\infty)\) be symmetric, \(P(1,b)=b\), with \(P(a,b+1)-P(a,b)\) nonincreasing in \(b\). Suppose \(P(a,3h+a-1)\ge3P(a,h)\) for all positive integers \(a,h\). Then \(P(a,a)\ge a^{4/3}\).

**CHECKED sharpening.** The boundary data can be reduced to \(P(1,1)=1\). In the dilation bound only \(h=a\) is needed. In fact
\[
 P(a,a)\ge\frac{3a-1}{2}\prod_{j=1}^{a-1}\left(1+\frac1{3j}\right).
\]

## Why it works

Let \(D_a=P(a,a),\ H_a=2D_a/(3a-1)\). Between \(a\) and \(4a-1\) the gain is at least \(2D_a\). Concavity bounds the first increment below by the average \(H_a\). Split the diagonal step at \((a-1,a)\). Symmetry and concavity give \(D_a-D_{a-1}\ge H_{a-1}+H_a\), so \((3a-3)H_a\ge(3a-2)H_{a-1}\). Start at \(H_1=1\). Since \((1+1/(3j))^3\ge 1+1/j\), the cube of the product is at least \(a\). The prefactor \((3a-1)/2\) is at least \(a\).

## Limits

The method needs both increments in the diagonal step. Reversing concavity reverses the secant comparison. In the paper the [multiplication profile](determinant-filtration.md) has upper bound \((2a-1)^{1/t}\) on the diagonal, so \(t\le3/4\). This does not supply a finite matrix algorithm by itself.

## Tried on

- **CHECKED — Wilson boxes (2026-12-26), failed for raw log partition functions.** A positive transfer spectrum gives \((\sum\lambda_i^b)^2\le(\sum\lambda_i^{b-1})(\sum\lambda_i^{b+1})\) by Cauchy–Schwarz. Thus the log has the opposite curvature, strictly for unequal positive levels. Negating it restores concavity but supplies no shifted tripling lower bound.
- **ARGUED — Rectangular multiplication exponents (2026-12-26), untested.** Look for two distinct long secants on an anisotropic ray. Losing either transverse increment defeats this particular exponent.
