---
name: Discriminant obstruction from a real involution
does: Force a nonsquare determinant from an isotropic graph and an involution reversing its slope.
use_when: A descent involution acts simultaneously on a binary form and on a nonsplit two-dimensional graph.
kind: algebraic
field: Arithmetic geometry
status: proved
checked: CHECKED the binary form calculation over an odd finite field and the prime-factor consequence
source: https://hexagonmath.org/2612.05832v2 Lemma 2.3 and Prop. 3.3 pp. 6–8
found: 2026-12-22
---

## Statement

PROVED inside Prop. 3.3. CHECKED isolated form. Let $p$ be odd, $W=\mathbb F_{p^2}$ viewed as a two-dimensional $\mathbb F_p$ space with a nondegenerate alternating form $e$. Let $D$ be a nonsingular symmetric binary form over $\mathbb F_p$. Suppose the graph $(x,\alpha x)$, $\alpha\in W\setminus\mathbb F_p$, is isotropic for $D\otimes e$ and stable under $M\otimes C$ where $M$ is an involutory isometry of $D$ and $C$ conjugates field multiplications by Frobenius. Then $\det D$ is nonsquare. For positive integral determinant $m$ lifting this class there is a prime divisor of $m$ with odd valuation that is nonsquare modulo $p$.

## Why it works

Scalar $M$ would force $\alpha=\alpha^p$. The two eigenspaces of $M$ are orthogonal, so in their basis $M=\mathrm{diag}(1,-1)$, $D=\mathrm{diag}(a,h)$. The new slope $\beta$ is a nonsplit fractional linear transform. Stability says $\beta^p=-\beta$, so $w=\beta^2$ lies in the base field but has no square root there. Multiplication by $\beta$ has determinant $-w$. Isotropy gives $a-hw=0$ and hence $ah=h^2w$. A basis change costs only a square. Factorization gives the final assertion.

## Limits

The source obtains isotropy from a polarization after lifting the graph to the full prime-power level. Restricting a pairing prematurely can erase the constraint. CITED the arithmetic inputs on projective images. I did not check the small-prime enumeration.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. No Wilson application seen. The intended target is Serre’s uniformity conjecture. The real-model hypothesis is the first thing to check before using this obstruction.
