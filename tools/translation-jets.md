---
name: Resolving coincident characters by transverse jets
does: Recover labels that agree on a subgroup using marked derivatives or translated evaluations.
use_when: Several interpolation columns agree on the allowed sampling locus.
kind: algebraic
field: Transcendence theory
status: proved
checked: none
source: [M21:716–832](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-conjectures-of-Leopoldt-and-Gross-Kuzmin-December-11-2026/build/main.tex#L716-L832) and [M25:518–648](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-p-adic-Schanuel-conjecture-December-11-2026/build/main.tex#L518-L648), [Methods L264–270](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L264-L270)
found: 2026-12-19
---

## Statement

If restricted characters have a common nonzero value and distinct logarithmic derivatives $\lambda_i$ along a one-parameter direction with restrictions $c e^{\lambda_i t}$, derivatives of orders $0,\ldots,r-1$ separate $r$ columns over characteristic zero. For polynomials of degree below $r$, constant terms of $P(X+a_i)$ at $r$ distinct shifts likewise separate coefficients.

## Why it works

Each matrix is a scaled Vandermonde. Marking translations permits evaluation even when the original logarithm has only one branch. For approximate data amplify the inverse error by the actual inverse norm.

## Limits

Coincident directions or a badly conditioned inverse destroy approximate decoding. A direction corrected at the true point alone can violate constraints at other samples.

## Tried on

- Yang–Mills mass gap (2026-12-19): Open. Place markers outside regulator operations. Replacing $1/z$ by $e^{xz}/z$ keeps the pole but shifts its finite part by $x$.
