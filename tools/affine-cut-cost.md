---
name: Parity and congestion costs on affine cuts
does: Compute the minimum reflection cost of an affine type D permutation cut by cut.
use_when: Two paths can pay for one crossing, but a single orbit or a preserved side can obstruct pairing.
kind: counting
field: Coxeter groups
status: proved
checked: CHECKED by Codex on the one-reflection lower bound and the endpoint parity mechanism by hand.
source: https://hexagonmath.org/pdf/2612.08178v2 pp. 1–7, Theorem 1, Lemmas 6–11 and Proposition 8, Lean description pp. 8–9
found: 2026-12-26
---

## Statement

PROVED. Let \(n\ge2,\ M=n+1,\ N=2M\). A bijection \(w:\mathbb Z\to\mathbb Z\) satisfies \(w(-i)=-w(i),\ w(i+N)=w(i)+N\). Assume the counts of \(i>0\) with \(w(i)<0\) and \(i>M\) with \(w(i)<M\) are both even. A reflection swaps \(x,y\) and all their simultaneous translates and negatives, where neither is a multiple of \(M\) and \(x\not\equiv\pm y\bmod N\). Its price is \(|x-y|\).

For \(0\le j\le n\), let \(d_j(i)\) count points \(\pm(j+1/2)+kN\) strictly between \(i,w(i)\). Over \(1\le i\le n\) form the sum \(f_j\) and maximum \(m_j\). Set \(b_j=1\) if \(f_j/2\) is odd and either integer interval \([-j,j]\) or \([j+1,N-j-1]\) is invariant under \(w\), and zero otherwise. The minimum total price of a factorization is
\(\sum_{j=0}^n\max(f_j/2+b_j,m_j)\).

## Why it works

Upward and downward crossings balance, so \(f_j\) is even. Each reflection of cut length \(e_j\) changes two paths. CHECKED. The triangle inequality changes the sum by at most \(2e_j\) and maximum by at most \(e_j\). In the tight case with a preserved side, a single endpoint in that side would have zero path length and preclude equality for positive \(e_j\). With neither endpoint there, preservation persists and \(e_j\) is even. With both there tightness forces \(e_j=0\).

For attainment choose a descent \(w(y)\le x<y\le w(x)\) maximizing image span when no orbit dominates. The third-orbit conditions in Lemma 9 ensure every cut pays its length. For a dominant downward orbit immediately crossing its dominant cut, move one step back, or three if the adjacent position is fixed. At the two end cuts the even-count hypotheses give \(4\mid f_j\), hence four units of slack in \(2d_j(y)-f_j\) under strict dominance. The other dominant case maximizes the opposing image inside the downward interval.

## Limits

The two parity conditions are essential at a fixed position. I did not independently check every third-orbit case in the descent argument. CITED. The author reports a Lean formalization. I read the printed declarations and did not replay that project.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use. A minimum over reflection words does not control the signed sum of Wilson surface weights.
