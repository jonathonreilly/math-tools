---
name: Local polynomial rows and a finite Hurwitz witness
does: Certify a family of nontrivial kernel elements with one extra matrix row and one finite group tuple.
use_when: Words use a fixed initial set of braid generators and their Laurent matrices seem to commute.
kind: computation-to-proof
field: Braid representations
status: proved
checked: CHECKED by Codex in Lean 4.33.1 for both finite evaluations in work/Braid.lean, reduction and coefficient bounds by hand
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/burau-faithfulness.html §§5–7, CC 1.49–1.55
found: 2026-12-28
---

## Statement

PROVED in the source using CITED library calculations. In the reduced column Burau convention on \(n\) strands, right multiplication of a row by \(\sigma_i\) changes only \(v_i\), to \(-t(v_{i-1}+v_i)-v_{i+1}\). Indices run from 1 to \(n-1\), with missing neighbours zero. For words \(A,B\) on \(\sigma_1,\ldots,\sigma_k\), test \(AB,BA\) on the \(k+1\) unit rows for \(n=k+2\). Clear one factor of \(t^{-1}\) per inverse letter. If these outputs agree as polynomials, and some tuple of \(k+1\) elements of a group has distinct final values under the two words acting successively by
\[
 (g,h)\mapsto(ghg^{-1},g),\qquad (g,h)\mapsto(h,h^{-1}gh)
\]
on the adjacent pair for a positive and a negative letter respectively, then \(AB(BA)^{-1}\) is nonidentity in the kernel for **every** \(n\ge k+1\).

## Why it works

CHECKED. For an inverse, multiply the untouched coordinates by \(t\) and replace the selected one by \(-t v_{i-1}-v_i-v_{i+1}\). The two orderings pay identical denominators. Input \(v_{k+1}\) is frozen apart from scaling. Setting it to zero handles the short matrix and all further inputs are spectators. The tuple maps are inverse, commute on disjoint pairs and either braid triple sends \((g,h,l)\) to \((ghlh^{-1}g^{-1},ghg^{-1},g)\). Append identities freely.

For a word length \(m\) the largest coefficient \(\ell^1\) norm in a cleared unit row is at most \(3^m\) by the recurrence. CHECKED shortcut added here. Test at \(t=2\cdot3^m+1\) in exact integers. Every coefficient of a difference has modulus less than this base, so reducing a zero value modulo the base and dividing recursively forces all coefficients zero.

Example with \(k=4\), digits standing for generators and bars for inverses. Take
\(p=\bar3\,211244432,\ q=\bar4\,32\bar1\bar1\,21122144444,\)
\(A=p^{-1}4p,\ B=q^{-1}43211234q\).
In the affine group of the three-element field put \(r_j(x)=j-x\). The seed \((1,r_0,r_0,r_0,r_1)\), with 1 the identity map, returns unchanged under \(BA\) and becomes \((1,r_1,r_0,r_2,r_1)\) under \(AB\). Lean checked these outputs and the five row equalities at the indicated base for \(m=61\). See [calculation](../work/Braid.lean) and [axioms](../work/Braid.log).

## Limits

The kernel checks concern concrete recurrences. Their interpretation, including the general \(k\) extension, is the hand argument above. A failed search in one auxiliary group proves no equality. Testing only the \(k\)-row truncation overlooks a potential boundary row. The coefficient bound uses this generator convention.

## Tried on

- Yang–Mills (2026-12-28), ARGUED. No direct use. An exact word collision can test information lost under a representation, but the Wilson observable averages over link variables and needs a quantitative trace estimate.
- Faithfulness tests for other braid representations (2026-12-28), ARGUED, untested. First check whether the matrix support of the generators stabilizes after adding boundedly many rows. The Hurwitz half survives independently.
