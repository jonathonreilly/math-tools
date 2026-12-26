---
name: Pairing two factorial expansions before ternary truncation
does: Test a dilation difference modulo a prescribed power of three with a number of terms independent of the index.
use_when: Two diagonal representations have a common leading face and tails with growing valuation.
kind: computation-to-proof
field: Supercongruences
status: proved
checked: Codex checked the reindexing, common factorial and digit sum
source: https://hexagonmath.org/2612.08031v1 §2 direct calculation at three and §5.1 An exact pairing and a polynomial test
found: 2026-12-26
---

## Statement

**PROVED** For \(N\ge1\) define
\[
 A(n)=\sum_{0\le3j\le n}(-1)^j3^{n-3j}\frac{(n+j)!}{(n-3j)!(j!)^4},
 \quad D=A(3N)-A(N),\quad g_m=(4m)!/(m!)^4 .
\]
For integer \(h\ge1,\ K=\min(N,\lfloor(h-1)/3\rfloor)\),
\[
 D\equiv(-1)^N\sum_{k=1}^K(-27)^kg_{N-k}
 \left[\binom{4N-k}{3k}-\binom{4N-3k}{k}\right]\pmod{3^h}.
\]
For \(K>0\) one can avoid large factorials. With \((x)_j\) falling factorial define
\[
 P=\sum_{k=1}^K(-27)^{k-1}(N-1)_{k-1}^4
 \left[\frac{(3K)!}{(3k)!}(4N-k)_{3K-k}
       -\frac{(3K)!}{k!}(4N-3k)_{3K-3k}\right].
\]
Then \(\min(h,v_3D)=\min(h,a+v_3P)\) with \(v_3(0)=\infty\) and
\(a=3+(4-6K-s_3(4N-3K)+4s_3(N-1)+s_3(3K))/2\), where \(s_3\) sums ternary digits.

## Why it works

**CITED** \(A(N)\) is the equal-index diagonal of \(1/(1-x-y-z+w-27xyzw)\). **CHECKED** Choosing \(k\) mixed monomials gives the second binomial. Substituting \(j=N-k\) at \(3N\) gives the first. The constant faces cancel and every discarded term has \(3k\ge h\). Extracting \((-1)^{N+1}27(4N-3K)!/[(3K)!((N-1)!)^4]\) from the retained sum gives \(P\). Legendre's formula gives \(a\).

## Limits

If \(a<0\), evaluate \(P\) at precision \(h-a\). An empty sum suffices when \(K=0\). A vanishing residue alone cannot establish equality. I did not verify the valuation distribution or all-height claims.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26). No use seen.
- **ARGUED** Uniqueness of the positive solution of \(A(3N)=A(N)\). Intersect the ternary test with the centered-phase restrictions of [phase-four-point](phase-four-point.md). Fixed precision cannot certify arbitrary exact zeros.
