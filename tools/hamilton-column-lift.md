---
name: Column lifting for Hamilton-square decompositions
does: Multiply a complete-graph Hamilton-square decomposition by a prime using a finite difference template and three variable slopes.
use_when: A blow-up covers every cross-column edge but must absorb all internal edges once.
kind: construction
field: Graph decompositions
status: proved
checked: Codex checked the determinant with a correction and the completion by hand. Lean checked all three difference tables in work/Cycles.lean.
source: https://doi.org/10.5281/zenodo.25646495 §2, pp. 1–2, Lemmas 4–6 and Table 1
found: 2026-12-26
---

## Statement

PROVED. A Hamilton square joins vertices one or two places apart in a cyclic order of all vertices. If \(K_n\), \(n\ge9\), partitions into Hamilton squares, so does \(K_{mn}\) for \(m=13\), or for \(m\in\{17,29\}\) with \(m\nmid n\).

Reusable certificate. For an odd \(n\ge9\) and prime \(m\ge5\), choose \(m\) points \((x_i,y_i)\) with all heights different modulo \(m\) and extend them by \(x_{i+m}=x_i+w,\ y_{i+m}=y_i\), \(\gcd(n,w)=1\). Require the \(2m\) differences to steps one and two to cover exactly once, up to simultaneous sign, all vertical nonzero differences and all differences with column step 1 or 2, except the following height sets. At step 1 omit \(\{0,\pm a\}\cup F\), at step 2 omit \(\{0,\pm a\}\cup2F\), each union disjoint, \(a\ne0\), and \(nf\ne0\bmod m\) for every \(f\in F\). These conditions suffice. The verified triples \((w,a,F)\) in increasing multiplier order are \((2,1,\emptyset),(1,4,\{1\}),(2,1,\{4,10,17,27\})\). The corresponding coordinate lists are in [Cycles.lean](../work/2026-12-26/b27/Cycles.lean).

## Why it works

CHECKED. Replace each base vertex by a column of \(m\) heights. For ordinary base cycles color the square of the column cycle with five colors \(s=0,\ldots,4\) by greedy coloring. For each \(j\bmod m\) traverse the columns \(m\) times at height \(j+s k\) on lap \(k\) for nonzero color and height \(k\) for zero. The two heights across any required pair determine \(j,k\) uniquely even across a lap boundary. For two nonzero colors the determinant is their difference up to sign. **Correction to Lemma 4**. With a zero color the two coefficient rows are \((0,1),(1,s)\), giving determinant \(\pm1\). Invertibility survives.

Use one special base cycle to absorb the internal edges. Repeat the template with the drift and all \(m\) vertical translates. Each listed difference sweeps a full translation class. Constant slopes \(f\) fill \(F,2F\). For the triple use a cyclic word on three symbols with unequal neighbors and counts \((t+1,t,t-1),(t+2,t,t-1),(t+2,t+1,t-1)\) respectively for \(n=3t,3t+1,3t+2\). To build it, distribute the other two letters into the gaps of the most frequent, once per type per gap and none empty. Assign \(0,a,-a\) to the symbols in all three cyclic shifts. The adjacent sums are negatives of the unused slope. The total increment is \(a\) times a nonzero count difference of magnitude at most three, so each cycle visits all heights.

## Limits

The Lean checks cover permutations of the heights and the signed difference multisets using integer column offsets. The general lifting proof is by hand. No replay of the paper's other families. CHECKED limitation for \(m=5\) in this template. The \(2m=10\) slots leave only one missing class per horizontal step if the two vertical classes are filled. Distinct heights force both missing differences to be zero. One straight zero-slope cycle cannot visit all heights.

## Tried on

- Parczyk–Rathke–Szabó Hamilton-square decomposition conjecture (2026-12-26) PROVED multiplication for the indicated orders. ARGUED test other primes by balancing the vertical count before searching coordinates. The obstruction above applies only to this particular completion at five.
- Yang–Mills (2026-12-26) ARGUED. No direct use. Disjoint edge classes do not decouple a plaquette measure.
