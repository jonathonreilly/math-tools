---
name: Splitting convex pair energy by rank distance
does: Converts near-minimal reciprocal energy into uniformity of block populations.
use_when: Paying the global energy and also charging local crowding would count pairs twice.
kind: multiscale
field: Analytic number theory
status: proved
checked: Codex checked disjointness of the pair ranges and telescoping for every index gap.
source: https://github.com/Javilop/erdos-950-prime-distances/blob/43143612c6c296f74a14788bbe28b7e7e454c0e2/paper.pdf pp. 6–7, Theorem 6, necessity directions
found: 2026-12-26
---

## Statement

**PROVED** (finite step). Take \(N\) distinct integers in a real interval of length \(X>0\), in increasing order, partitioned into consecutive blocks each containing at most \(H\) possible integer sites and of length at most \(H\), \(H\) a positive integer. Let \(m_i\) be the populations. For nonnegative decreasing convex \(g\) on \((0,\infty)\), put
\(B(m,V,h)=\sum_{h\le j<m}(m-j)g(jV/(m-j))\).
Then
\[
 \sum_{p<q}g(q-p)\ge B(N,X,H)+\sum_i B(m_i,H,1).
\]
For primes in \([X,2X)\), \(g(t)=1/t\), \(L=\log X\), energy at most \((1+o(1))N\) implies \(\sum_i(m_i-H/L)^2=o(XH/L^2)\) for each fixed \(0<a<1,\ H=\lfloor X^a\rfloor\), using adjacent length-\(H\) blocks with the last truncated.

## Why it works

**CHECKED** In any list of span \(V\), differences \(x_{i+j}-x_i\) sum to at most \(jV\) by cancellation. Use Jensen. A within-block pair has global index gap at most \(H-1\), so none is charged globally. **PROVED** For reciprocal energy the global term gives at least \((1-a-o(1))N\) by the prime number theorem (CITED). Blocks with \(m_i\ge H/L^2\) give at least \((a-o(1))Lm_i^2/H\) each by summing \((m_i-j)^2/(jH)\). Smaller blocks have negligible total squares. This exhausts the available variance.

## Limits

The coefficient vanishes at \(a=0\). The source also uses \(g(t)=\log(5+t)/(5+t)\) for squared potentials. I did not check all higher-moment estimates. The prime energy hypothesis is conditional.

## Tried on

- Primes in short intervals (2026-12-26) — PROVED conditional reduction in Theorem 6. It does not supply the near-minimal energy.
- Yang–Mills (2026-12-26) — ARGUED no useful spectral bound from this alone. Equally spaced low energies can reach zero as the volume grows.
