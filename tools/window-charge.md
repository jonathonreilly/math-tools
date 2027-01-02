---
name: Endpoint selection for reciprocal potentials
does: Charges a weighted window and its remote past to one predecessor potential with bounded loss.
use_when: An average detects a cluster but its best endpoint is unknown and windows may be empty.
kind: bound
field: Analytic number theory
status: proved
checked: Codex checked the pair factorization, the empty case and the many-point threshold.
source: https://github.com/Javilop/erdos-950-prime-distances/blob/43143612c6c296f74a14788bbe28b7e7e454c0e2/paper.pdf pp. 1–2, Lemma 2 and p. 4, Theorem 5
found: 2026-12-26
---

## Statement

**PROVED** For finite \(A\subset[0,D]\), \(B\subset(-\infty,-H]\), \(D\ge0,H>0,b>0,5b\ge4(D+2)\), \(\ell\in\mathbb R\), let \(c(x)=1/\max(b,b+\ell-x,1+x-\ell)\). Suppose every \(p\in A\cup B\) has \(\sum_{q\in A\cup B,q<p}(1+p-q)^{-1}\le R\), \(R\ge0\). Then
\[
 \sum_{y\in B}(D+1-y)^{-1}+\sum_{x\in A}c(x)\le R+H^{-1}+b^{-1}.
\]

## Why it works

**CHECKED** At every local endpoint the remote contribution dominates the displayed remote sum. If \(A\) is empty use the last remote point, paying \(1/H\) for itself if present. Otherwise let \(U\) be the maximum local-only potential. For two points \(x<y\), denominators \(a,d\) of their weights satisfy \(a+d-b\ge1+y-x\). The difference \(1/b+1/(a+d-b)-1/a-1/d\) has numerator \((a-b)(d-b)(a+d)\) over \(bad(a+d-b)\).

For \(m+1\ge3\) points remove the last \(M\). If \(U<m/b\), summing the bounds on predecessor counts \((x+1)U\) over the first \(m\) gives \(\sum(x+1)\ge bm/4\). Hence \(\sum(M+1-x)\le m(D+2-b/4)\le mb\). Harmonic versus arithmetic means gives \(U\ge m/b\), a contradiction. Now bound each weight by \(1/b\). Singletons are automatic.

## Limits

The \(1/b\) loss survives any averaging. In the prime application the remote mean and the local excess need the same sieve weights. I did not verify the Bombieri–Vinogradov input or the full numerical specialization.

## Tried on

- Erdős 950(ii) (2026-12-26) — PROVED in §4 for a fixed excess. A fixed window cannot itself give arbitrarily large excesses.
- Yang–Mills (2026-12-26) — ARGUED no direct use. The proof needs a positive one-sided inverse-distance kernel on an ordered set of events.
