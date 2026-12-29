---
name: Rounding symmetric factors in an admissible residue class
does: Realize every large even order as an odd multiple of two units modulo six plus a small odd remainder.
use_when: An inflation construction covers orders qxg plus a hole of bounded relative size and constrains the prime factors of xg.
kind: construction
field: Combinatorial designs
status: proved
checked: CHECKED by the reader, the simultaneous congruences, the strict size inequality and the general residue spacing.
source: https://arxiv.org/pdf/2612.40199 pp. 8–9, Lemma 4.3 and Thm. 4.2
found: 2026-12-26
---

## Statement

**PROVED** For odd positive integer \(q\), integer \(d_0\ge1\), and real \(Y>0\) suppose
\[
 Y>d_0+6+36q+(12q+1)\sqrt{2Y}.
\]
Every even integer \(v\ge qY^2+d_0\) has \(v=qxg+d\) with \(d\) odd, \(\gcd(xg,6)=1\) and \(d_0\le d\le x\le g\), all integral.

## Why it works

**CHECKED** Put \(T=(v-d_0)/q,\ n=\lceil\sqrt T\rceil,\ t=\sqrt{n^2-T}<\sqrt{2n}\). Choose the least \(h\ge t\) of parity opposite to \(n\), congruent to one modulo three if \(3\mid n\) and zero otherwise. Thus \(h-t<6\) and \(x=n-h,\ g=n+h\) are both units modulo six. Then
\[
 d=d_0+q(h-t)(h+t)<d_0+12q\sqrt{2n}+36q,\qquad x>n-\sqrt{2n}-6.
\]
Dividing the hypothesis by \(Y\) gives a decreasing right hand side, so it holds at \(n\ge Y\) too. Hence \(x>d\), and parity follows from the product. The square root of the original rounding error makes the new error of order \(v^{1/4}\) for fixed \(q,d_0\).

**CHECKED** More generally, if every center \(n\) permits an admissible \(h\in[t,t+B)\), use \(d_0+B+qB^2+(2qB+1)\sqrt{2Y}\) on the right. Parity and other restrictions must be checked separately.

## Limits

**PROVED** The application uses \(q=59,d_0=5\) and \(Y=1\,010\,000\). The method requires all admissible small holes, or an additional condition guaranteeing one. I did not replay the computer-assisted reduction of the threshold in the appendix.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) — No use seen in the Wilson bound. Rounding volumes into a product plus a small residual region does not bound its free-energy contribution in absolute units.
- **ARGUED** Orthogonal array existence spectrum (2026-12-26) — use a shorter admissible spacing or a smaller seed to lower the sufficient order. First check that the required inner designs exist for every returned \(d\). Open for improved bounds.
