---
name: Resultant budget for translated collision patterns
does: Bounds repeated residue values across primes while allowing a different worst interval for each value.
use_when: Two nearby coincidences force a common root and many translates may occur at one prime.
kind: counting
field: Number theory
status: proved
checked: Codex checked the rank loss for small primes and the overlapping triple count.
source: https://github.com/jrusakie/erdos-1056/blob/16f6311dd73cc8aa4f4af47611c89f67418d0759/1056.pdf pp. 1–3, Lemma 3, Theorems 1 and 4
found: 2026-12-26
---

## Statement

**PROVED** For prime \(p\) let \(K_p(r,N)\) be the maximum occurrences of \(i!\equiv r\bmod p\) in any interval of at most \(N\) indices in \([0,p-1]\). For integers \(8\le M\le N\),
\[
 \sum_p\log p\sum_{r\in\mathbb F_p^\times:K_p(r,N)\ge M} K_p(r,N)
 \ll (N/M)^4\log(2N/M).
\]
If \(C_p(H)\) is the largest number of pairs \(0\le i<j<p\) with \(i!\equiv j!\pmod p\) in an interval of at most \(H+1\) consecutive indices, \(\sum_p\binom{C_p(H)}2\log p\ll H^5\log(2H)\) for integers \(H\ge1\).

## Why it works

**CHECKED** For distinct nonempty integer intervals \(J,J'\subset[1,H]\) of sizes \(a,b\), use \(F_J=\prod_{j\in J}(Z+j)-1\). In any proper monic integral factorization the two factors sum to zero at all \(-j\), impossible by degree. Thus the two polynomials are coprime over the rationals. Each distinct common residue root supplies an independent evaluation row annihilating the Sylvester matrix mod \(p\) by Vandermonde. Complete these rows to a basis over the field and lift. The determinant is divisible by \(p\) once per root, even if \(p<a+b\). Hadamard bounds its log modulus by \(O(ab\log(2H))\).

**PROVED** Normalize an equal triple by its left index. Its two gaps give \(O(H^2)\) patterns of span at most \(H\), each translation one root. Two distinct pairs, even overlapping, similarly use \(O(H^3)\) patterns. **CHECKED** Set \(H=\lceil8N/M\rceil\). In a maximizing list of \(m\ge M\) occurrences the sum of spans of consecutive triples is at most \(2N\). At most \(M/4\) spans exceed \(H\), leaving at least \(m/2\). Different residues cannot share a triple.

## Limits

Nonzero resultants and injectivity of translations mod \(p\) are essential. This is an average over primes. I did not replay the companion formalization.

## Tried on

- Erdős 1056 (2026-12-26) — PROVED a tail bound. It allows exceptional primes, so cannot bound the longest chain absolutely.
- Yang–Mills (2026-12-26) — ARGUED no use. No discrete translate variable with a common arithmetic budget for the Wilson spectra is apparent.
