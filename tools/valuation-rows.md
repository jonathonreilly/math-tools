---
name: Sparse prime rows preserving all other valuations
does: Builds two disjoint sets of subpower size supporting arbitrary finite translation requests.
use_when: An arithmetic test may ignore one sparse set of primes but all other valuations must remain exact.
kind: construction
field: Elementary number theory
status: proved
checked: Codex checked the two size ranges and the row separation by hand.
source: https://github.com/jrusakie/erdos-675/blob/5894d927f5795fdaa49517155d4dd8c79fbf459b/675.pdf p. 7 onward, §6, Theorem 9
found: 2026-12-26
---

## Statement

**PROVED** There exist disjoint prime sets \(U_0,U_1\) such that for every fixed positive integer \(r\), \(|(U_0\cup U_1)\cap[1,x]|^r\le x\) eventually. For either \(c=0,1\) and every \(n\) there is \(t\ge1\) such that \((a+t)/a\) is an integer supported on \(U_c\) for every \(1\le a\le n\).

## Why it works

**CHECKED** At length \(k\) and previous bound \(b\), take an arbitrarily large integer \(R\ge b,\ y=R^k,\ L=y^{4k}\). For \(1\le i\le L\) take \(t=(y!)^2i\). Prime factors of \(1+(y!)^2i/a\) exceed \(y\). Through \(L\) each prime excludes at most \(1+L/p\) indices per \(a\). Averaging gives some row with at most \(2k(1+\log L)\) such primes. Choose \(R\) to absorb these and \(b\). All factors together number at most \(k(2y+4k+1)\le y^3\) by size and the lower cutoff. For \(b^k\le x<y\) there is no new factor, for \(y\le x\le L\) the count including the old part is \(\le R\), and beyond \(L\) it is \(\le y^4\). Increase the bound beyond every new prime and alternate sides as \(k\) increases. Later rows start beyond their own thresholds, so the estimates concatenate.

## Limits

This does not give a short translation. Only factors outside the designated row set are protected. I did not replay the companion Lean proof.

## Tried on

- Erdős 675 (2026-12-26) — PROVED simultaneous recurrence for both sides of a modified prime partition. It does not settle recurrence for exact sums of two squares.
- Yang–Mills (2026-12-26) — ARGUED no use. Sparse arithmetic exceptions have no corresponding Wilson measure estimate.
