---
name: Two first-order residues detecting a binary obstruction
does: Combines two multiplicative relations at different divisibility levels to isolate the trivial character in one residue field.
use_when: Several flat transforms share sign coefficients and one can force odd torsion for ratios of products.
kind: rigidity
field: Combinatorial design theory
status: proved
checked: Codex by hand, both exact differences, local reductions and the order-four exception
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-circulant-Hadamard-conjecture-September-23-2026/paper.pdf §4, first-order lemma and proof of main theorem
found: 2026-12-22
---

## Statement

**PROVED (contradiction step).** Let \(P=C_{u^2}\) for odd \(u>1\), and \(H_0,\dots,H_3\in\mathbb Z[P]\) have all coefficients in \(\{-1,1\}\). Define
\[
 c=(H_0+H_1+H_2+H_3)/2,\quad d=(H_0-H_1+H_2-H_3)/2,\quad
 g=(H_0-H_2+iH_1-iH_3)/2.
\]
These three elements cannot all satisfy \(xx^*=u^2\,1_P\). Star conjugates and inverts. More precisely the contradiction only needs that the evaluations of \(c,d,g\) below are units at a common prime over 2 and both alternating products of ratios have odd order.

## Why it works

**PROVED.** Index characters by subsets \(S\) of primes dividing \(u\), using a fixed primitive \(p\)-th root on each chosen primary generator and 1 elsewhere. Work in the ring generated over \(\mathbb Z\) by these roots and \(i\), localized at a maximal ideal over 2, denoted \(O\) with maximal ideal \(\mathfrak m\). The scalar norm gives units. By [alternating descent](alternating-character-product.md), \(r_S=d_S/c_S,\ w_S=g_S/c_S\) have odd-order alternating products with exponents \((-1)^{|S|}\). Individual ratios need not be torsion.

**CHECKED.** Put \(b=(H_1+H_3)/2,\ J=\sum_{z\in P}z\). Coefficient parity gives \(H_2+iH_3=(1+i)J+2U\) with \(U\) Gaussian integral. Subtraction gives \(d-c=-2b,\ g-c=(i-1)b-(H_2+iH_3)\), so
\[
 \frac{r_S-1}{2}=-b_S/c_S,\qquad
 \frac{w_S-1}{1+i}=i b_S/c_S-J_S/c_S-(1-i)U_S/c_S.
\]
Both normalized differences are integral in \(O\). In the residue field \(i=1\), so their sum is \(J_S/c_S\). Both alternating products reduce to one and thus equal one by odd torsion. For either nonzero \(t=2,1+i\), the map \(1+tL\mapsto L\bmod\mathfrak m\) is additive on products, since the extra term is \(tLM\). Apply it at each level separately, then add in the **same** field. This forces \(\sum_S(-1)^{|S|}J_S/c_S=0\) there. All nontrivial evaluations of \(J\) vanish by translation, leaving the unit \(u^2/c_\varnothing\).

## Limits

**CHECKED.** At \(u=1\), the signs \((1,1,1,-1)\) give \(c=d=1,g=i\). The second product has order four and reduction alone cannot kill it. Zero entries in a weighing matrix can destroy the common parity identity. I did not check the separate cited odd Barker classification.

## Tried on

- **ARGUED • Yang–Mills (2026-12-22, no direct use).** A centre twist supplies signs for some representations but no odd-torsion identity for the partition function. Test that identity before trying any residue argument. It would also have no direct analogue for a centreless group.
