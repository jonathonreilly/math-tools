---
name: Uniform torsion from topology in codimension one
does: Bound the torsion exponent in Weil class groups using bounded comparison models and individual finite generation.
use_when: Models agree only outside codimension two and no uniform presentation of their class groups is known.
kind: bound
field: Algebraic geometry
status: proved
checked: CHECKED by Codex for the free-rank exclusion and the final integral multiple
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Relative-denominators-and-effective-systems-for-log-Calabi-Yau-fibrations-September-27-2026/build/sections/torsion.tex#L145-L299 (regular loci and Kummer theory) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-Pluricanonical-Iitaka-Fibrations-October-3-2026/build/sections/denominators.tex#L532-L675 (arbitrary fixed dimension)
found: 2026-12-26
---

## Statement

**PROVED (intermediate step).** Consider a collection of normal integral complex projective varieties \(Z\), each isomorphic outside subsets of codimension at least two on both sides to normal fibres in one bounded projective family of finite type. Suppose each \(\mathrm{Cl}(Z)\) is finitely generated. Then there is a common \(T\ge1\) killing their torsion. If \(D\sim_{\mathbb Q}0\) and \(qD\) is integral Weil then \(TqD\) is principal.

**PROVED application in 034.10.** In fixed dimension take \(Z\) with a rationally connected smooth projective resolution, \(D=K_Z+B+M_Z\sim_{\mathbb Q}0\) generalized klt, effective \(B\) in a fixed rational descending-chain coefficient set, nef b-divisor data with fixed \(p\mathbf M\) b-Cartier. Then one principalizing multiple works throughout. The earlier paper states this through dimension four.

## Why it works

**PROVED.** For \(U=Z_{\rm reg}\), removing complex codimension at least two preserves the fundamental group by transversality of paths and homotopies. Stratify the comparison family for flatness and use the whole relative smooth locus. Semialgebraic triviality and triangulation (CITED) give finitely many finitely generated \(H_1(U,\mathbb Z)\). Normality gives \(\mathrm{Pic}(U)=\mathrm{Cl}(Z)\) and constant units. Kummer theory and finite-cover comparison (CITED) identify \(\mathrm{Cl}(Z)[a]\) with \(\mathrm{Hom}(H_1(U,\mathbb Z),\mu_a)\).

**CHECKED.** For fixed \(Z\) the left order is bounded over all \(a\), so one free summand on the right would already contradict it. Take the lcm of the remaining finite groups' exponents. This avoids needing a uniform bound on class group generators. In the application pushforward from the resolution with \(\mathrm{Pic}^0=0\) gives finite generation. Extract one allegedly falling discrepancy at a time. Its complementary coefficient increases, preserving the descending-chain condition, so global ACC forces a positive lower bound. Boundedness up to codimension one follows from a CITED theorem of Birkar. Clear finite boundary denominators and \(p\) before applying \(T\).

## Limits

**CHECKED.** An elliptic curve alone defeats the assertion without a restriction on \(\mathrm{Pic}^0\). A finite list of topologies by itself permits free homology. I did not check the generalized extraction or boundedness theorems.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No use seen. Bounding discrete torsion neither bounds the number of light neutral states nor separates their energies.
- **ARGUED · Generalized index conjecture (2026-12-26).** Applies to the rationally connected branch. A positive-dimensional Picard variety is the immediate obstruction to using it unchanged elsewhere.
