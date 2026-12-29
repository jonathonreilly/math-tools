---
name: Exact tensor repair from orbitwise coverage
does: Recover the original tensor over any field from subexponentially many copies with coordinate holes.
use_when: Surviving coefficients are unchanged and each variable orbit has a small missing fraction.
kind: construction
field: Algebraic complexity
status: proved
checked: CHECKED by Codex — verified the orbit union bound and supplied a smaller signed inclusion–exclusion construction. This does not check the numerical exponent.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Staggered-extraction-for-exact-matrix-multiplication-over-every-field-September-24-2026/Staggered-extraction-for-exact-matrix-multiplication-over-every-field-September-24-2026.pdf §4, uniform inherited masks and exact repair lemmas
found: 2026-12-26
---

## Statement

**PROVED.** Let \(Q\) be a finite trilinear tensor over any field with at most \(e^{bN}\) nonzero monomials, and \(G\) a finite group of coefficient-preserving basis permutations acting separately on the legs. Obtain \(H\) by deleting variables, with at most fraction \(C/N\) missing from **each** orbit on every leg. For \(b,C>0,\ N>3C\), take
\[
 L=\left\lceil\frac{(b+1)N}{\log(N/(3C))}\right\rceil .
\]
Then a direct sum of at most \(2^{3L}\) copies of \(H\) restricts by legwise linear maps to \(Q\), every monomial supplied once. Thus the cost is \(\exp(O(N/\log N))\) for fixed \(b,C\).

## Why it works

**CHECKED.** One uniform symmetry fails a given monomial with probability at most \(3C/N\) by union over its variables. With \(L\) independent shifts, the probability of any uncovered term is at most \(e^{-N}\). Fix a cover. Label each variable by the subset of shifts in which it survives. For each triple of labels supporting a monomial, the three subsets intersect. Choose a shift in their intersection, restrict one copy to this rectangle and map the surviving variables to their original names. Rectangles partition all monomials.

**CHECKED improvement if signs are allowed.** Use at most \(2^L-1\) copies. For each nonempty subset \(J\) of shifts take one shift in \(J\) and keep on each side just the variables present in **all** of \(J\). Multiply one leg by \((-1)^{|J|+1}\). A term covered in \(r\ge1\) shifts receives multiplier \(\sum_{j=1}^r(-1)^{j+1}\binom rj=1\) over the integers, hence in every characteristic. This saves copies at the price of cancellation. [Masks.lean](../work/Masks.lean) verifies the signed expansion on a covered term and the count including the empty subset over any commutative ring. The empty subset contributes one and is removed before reversing the sign. Neither construction assumes independence among the three legs within a shift.

**PROVED route to the premise.** For independent permutations of two halves within each fixed parent class, a specified pair with frequencies \(a,b\) in a class of size \(n\ge2\) has count variance \(n^2a(1-a)b(1-b)/(n-1)\le n/8\). For a fixed number of pair-frequency tests on populations of size proportional to \(N\), fixed positive slack in their mean windows gives the orbitwise \(O(1/N)\) loss by Chebyshev, provided the permutation actions preserve the full ideal tensor and the windows hold uniformly over allowed orbits.

## Limits

Deleting selected monomials inside a retained rectangle invalidates both reconstructions. Small average loss can hide an entirely deleted orbit. Linear identification can increase norms. This is an existence statement, with no efficient cover search implied.

## Tried on

- **ARGUED — SU(2) replica traces (2026-12-26), failed for average truncation.** A representation cutoff can delete a full permutation orbit, for example a constant high-spin word. Even when coverage holds, a subexponential cost in the number of replicas needs a separate argument to become an absolute log-pressure error.
- **ARGUED — Exact tensor rank over small fields (2026-12-26), worked for the paper's repair.** Before using a degeneration, test whether all damage is expressible as variable deletion. Signed repair avoids division by coverage multiplicity.
