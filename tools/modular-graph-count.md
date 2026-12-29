---
name: Short integer graphs from divisible minors
does: Forces a low-degree relation and bounds the number of distinct abscissae on a short modular graph.
use_when: One coordinate is linear in the congruence and only one prime factor is guaranteed to see a nonzero right side.
kind: counting
field: Diophantine counting
status: proved
checked: Codex checked the columns, resultant alternative and a qualitative divisor-bound version. No numerical exponent optimization or Lean replay.
source: https://doi.org/10.5281/zenodo.25648746 p. 2 and archive Standalone.lean, TripleDet, TripleMod, graph_count and inverse_square
found: 2026-12-26
---

## Statement

**PROVED** with explicit divisor budgets in the archive. **CHECKED** consequence. Fix an integer \(d\ge1\), \(\epsilon>0\), integers \(m,z\), and positive integer bounds \(U,W,L\). Suppose a prime \(q\mid L\) satisfies \(q>U,\ q\nmid z\). For integer points with distinct \(x\), \(0\le x\le U,\ |y|\le W\), and \((m+x)^2 y\equiv z\bmod L\), assume
\[
 (2d+2)!\,U^{\binom d2+\binom{d+2}2} W^{d+2}<L^d .
\]
Their number is \(O_{d,\epsilon}(\max(2,U,W)^\epsilon)\).

## Why it works

**CHECKED.** Use columns \(x^i,\ 0\le i<d\), and \(yx^j,\ 0\le j\le d+1\). In decreasing \(j\ge2\) replace \(yx^j\) by \(x^{j-2}((m+x)^2y-z)\). These determinant-preserving operations give \(d\) columns divisible by \(L\). The displayed bound on full minors forces rank loss. Minors of a maximal independent submatrix now give a nonzero relation \(F(x)y=G(x)\) of degree at most \(d+1\) and height polynomial in \(H=\max(2,U,W)\), with exponent depending only on \(d\).

If \(F=0\), count roots. Otherwise cancel the polynomial gcd, discarding its at most \(d+1\) roots. Primitive integer factors still have polynomial height, for example by bounding roots of the original polynomial by one plus its height and using the leading coefficient divisor bound. For nonconstant remaining \(F\), its value divides the nonzero integer resultant of the coprime pair by Bézout, with constant right polynomial handled directly. The resultant is polynomially bounded by its determinant expansion. Use the usual divisor bound and at most \(d+1\) preimages per signed value. If \(F\) is constant, remove common content. Modulo \(q\), \((m+x)^2G(x)-zF\) is nonzero as a polynomial, by evaluation at \(-m\) if \(q\nmid F\), and by primitivity otherwise. Distinct abscissae remain distinct modulo \(q\).

## Limits

The last step is why a single suitable prime suffices. Height control and strict minor inequality matter. This bounds distinct abscissae, not unrestricted vertical multiplicities.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), no use identified.** The small-integer lift and divisibility threshold have no established analogue for Wilson averages.
- **ARGUED · Squarefree correlations (2026-12-26), untested beyond this application.** In a three-prime remainder estimate test the strict determinant inequality before subdividing into shorter intervals.
