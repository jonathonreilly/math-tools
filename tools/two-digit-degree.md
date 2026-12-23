---
name: Two-digit maximal degree criterion
does: Turns a linear modular degree bound on an operator-stable family into polynomiality of one integer series.
use_when: An Euler differential system controls the top coefficient but reduction modulo one prime leaves spurious large degrees.
kind: rigidity
field: Arithmetic differential equations
status: proved
checked: Codex checked the unit derivative, repeated roots and passage to equality
source: https://hexagonmath.org/2612.05857v1 §2, Lemma 2.1 and Proposition 2.2 (3–4)
found: 2026-12-22
---

## Statement

PROVED · Fix a split monic \(\Phi\in\mathbb Q[T]\) with rational roots, allowing multiplicity. Let \(g\in\mathbb Z[[x]],\theta=x\,d/dx\). Suppose for infinitely many primes \(p\) there is a family \(U_p\) of integer series containing \(g\), each reducing to a polynomial of degree at most \(Cp\) with \(C\) fixed. Assume for every \(u\in U_p\) and every \(F\in\mathbb Z[T,\binom Tp]\) divisible by \(\Phi\) in \(\mathbb Q[T]\) that \(xF(\theta)u\in U_p\). Then \(g\) is a polynomial.

## Why it works

CHECKED · At any maximal nonzero reduced degree \(m\), every such \(F(m)\) must vanish modulo \(p\) or shifting creates a larger degree. For \(p\)-integral \(\alpha\), \(f(T)=\prod_{j=0}^{p-1}(T-j)\) reduces to \(T^p-T\). If \(m,\alpha\) agree mod \(p\), the divided difference of \(f\) is a unit since the derivative is \(-1\). Equality also of \(\binom mp,\binom\alpha p\) mod \(p\) forces equality mod \(p^2\), as \(v_p(p!)=1\). Both binomial values are \(p\)-integral.

Unless some root agrees mod \(p^2\), choose for **each occurrence** of a root a separating coordinate \(T\) or \(\binom Tp\), subtract its value at the root and clear prime-to-\(p\) denominators. Their product contradicts maximality. For a fixed root \(a/b\), \(|bm-a|=O(p)<p^2\) eventually. Thus all large-prime degrees are bounded by the fixed roots, and each higher coefficient of \(g\) vanishes.

## Limits

The binomial operator acts before reduction. Mere closure under \(\theta\) misses the second digit. The family, rational exponents and linear degree bound are substantive. I did not replay the reported Lean formalization or check §§5–7 in full.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No use seen. There is no integer series with this closure and uniform degree control for the Wilson pressure.
