---
name: Bounding convolution order on the simple blocks of a double
does: Turn determinant periods and block dimensions into a common trivial Sweedler power.
use_when: A power operation is nonlinear in the original objects but is represented by multiplication by a central element upstairs.
kind: algebraic
field: Finite Hopf algebras
status: proved
checked: CHECKED by Codex. Derived the blockwise least common multiple and compared the two exponents by hand.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/hopf-exponent-conjecture.html — §§4–6, HE 2.7, 2.10–13, 1.13–14. Compare https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/hopf-frobenius-schur.html §5, HF 2.5–7
found: 2026-12-28
---

## Statement

PROVED (HE 2.12–13) with CITED structural inputs. For a finite-dimensional involutory Hopf algebra $H$ over an algebraically closed field of characteristic zero, write $d=\dim H$ and $\psi_m=\mathrm{id}^{*m}$ under convolution $(f*g)(h)=\sum f(h_1)g(h_2)$. Then $\psi_{d^3}=\eta\varepsilon$ (counit followed by unit). Semisimplicity of $H$ suffices by Larson–Radford.

Reusable version. In a split semisimple finite algebra let $u$ be central. For every simple block $V_i$ suppose $\det(u|V_i)^{L_i}=1$ with positive integers $L_i$. Whenever $u^m=1$ implies $\psi_m=\eta\varepsilon$, a valid index is
$$B=\operatorname{lcm}_i\bigl(L_i\dim V_i\bigr).$$
The least positive trivial index divides $B$.

## Why it works

CHECKED. Each scalar $\lambda_i$ has $\lambda_i^{L_i\dim V_i}=1$. All blocks together detect equality, and division with remainder gives the last assertion. CITED. In $D(H)$ the canonical Drinfeld element has the required centrality and power implication via the antipode action. Factorizability gives $(\dim V_i)^2\mid d^2$, hence $\dim V_i\mid d$. HE uses $L_i=d^2$. HF uses the general determinant estimate $L_i=d^4$ and even allows $d^2$ for dimensions, yielding $d^6$. Only the prime support matters there.

## Limits

I did not reprove the determinant estimate, double identities or dimension theorem. Dropping semisimplicity fails even for $u=1+x$ in $\mathbb C[x]/(x^2)$, invisible on simples. Over $\mathbb C$ a triangular structure on $H$ further reduces the index to $d$ by transmuting the coproduct and splitting into pieces by first trivial power (HE 1.13–14). See [period-pieces](period-pieces.md) for a sufficient test and obstruction. The tensor trace divisibility there is CITED, and an R-matrix on the double does not supply triangularity on $H$.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. No direct use. A period of a central symmetry allows unit-modulus excited eigenvalues. The bound also grows with truncation dimension.
- Kashina exponent conjecture (2026-12-28) · ARGUED, open in §6. Seek blockwise orders dividing $d$. The determinant argument alone loses a factor of the block dimension even when the determinant period divides $d$.
