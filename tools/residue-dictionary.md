---
name: Residue tests for exact redundancy in analytic dictionaries
does: Separate logarithmic and exponential columns from algebraic columns before testing rational numerators at private poles.
use_when: A nearly singular sampled matrix mixes fractional powers, reciprocals, logarithms, trigonometric functions and their affine multiples.
kind: algebraic
field: Differential algebra and system identification
status: proved
checked: Codex checked the shared-pole residues and denominator collisions by hand. No modular rank or regression rerun.
source: https://arxiv.org/pdf/2612.37400v1 §§3–4, Proposition 8.1 and Lemmas 8.2–8.3, PDF pp. 5–8
found: 2026-12-29
---

## Statement

PROVED · Positive-interval case, in a basis form. Let \(I\subset(0,\infty)\) be an open interval of positive length, \(s=\sqrt x\). The following functions together are linearly independent over \(\mathbb C\).

- \(s^k\) for \(k=0,1,\ldots,8,10\).
- \(1/(c+s^q)\) for \(q=2,3,4,6\) and \(c=1/2,1,2,4,8\), also \(s^2/(c+s^q)\) for the same list except \(q=2\).
- Each of the following functions and its product with \(x\). Use \(\log x,\log(1+x),\log(c+x^2)\) for \(c=1/10,1/2,1,2\), \(\arctan(bx)\) for \(b=1/2,1,2,3,5\), \(e^{ax/10}\) for \(a\in\pm\{1,3,5,10,15,20,30\}\), and both sine and cosine of \(bx/2\) for \(b=1,2,3,4,6,10\).

To reduce a redundant list, merge equal powers and use \(s^2/(c+s^2)=1-c/(c+s^2)\).

## Why it works

CITED · Kolchin–Ostrowski over \(\mathbb C(s)\) in the meromorphic field on the half-plane \(\Re x>0\), using the positive branch of \(s\). For primitives with derivative in the base and nonzero exponentials with logarithmic derivative there, dependence forces a nontrivial constant linear combination of primitives or nontrivial integer power product of exponentials into the base, assuming common constants and characteristic zero.

CHECKED · Take generators \(e^{x/10},e^{ix/2}\). The logarithmic derivative in \(s\) of a nontrivial product grows linearly, impossible for a rational function. Differentiate the primitives. A rational derivative in \(s\) has zero residues. Pullback by \(x=s^2\) preserves residues off zero and doubles the one at zero. At shared poles \(x=\pm i\) the equations are \(u\pm v/(2i)=0\), so neither log nor arctangent survives. Other poles are private. Distinct Laurent monomials now separate the exponential terms.

For the rational part, a common root forces the exponents to have the same 2-adic valuation by comparing arguments. Only 2 and 6 can collide, with constants \(c,c^3\). Degree six retains at least four private roots. Every denominator of degree at least three therefore forces its numerator of degree at most two to vanish. Strip those first, then the quadratics.

## Limits

Grid-specific. Recompute residues and private root counts on any other grid. No lower bound on a sampled singular value follows. A trajectory can also satisfy extra identities.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) — No direct use seen. Independence of features of a coupling says nothing about conditioning or uniform control of the residual on growing tori.
