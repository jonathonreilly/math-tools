---
name: Forcing additive matrices with one balanced valuation
does: Encode all rectangular mixed differences and the total mass of a bounded integer matrix in one linear equality.
use_when: A common tight resource budget must enforce many independent equalities on each participant.
kind: rigidity
field: Combinatorial allocation
status: proved
checked: Reader checked the no-carry extraction and the final two cases of the sharing contradiction. Other sharing models not checked.
source: https://arxiv.org/pdf/2612.40088v1 §5, Theorem 3, equations (4)–(23), pp. 12–16
found: 2026-12-26
---

## Statement

PROVED. For n≥2, D≥1 integers let Q=2D+1 and h=(n−1)². Fill the leading (n−1) square of d with distinct powers Q⁰ through Q^{h−1}. Complete the last column and row to zero row and column sums. Put \(w_{ab}=Q^h+d_{ab}>0\). For any integer matrix y with entries in [0,D],
\[
 \langle w,y\rangle=DnQ^h
 \quad\Longleftrightarrow\quad
 \sum y_{ab}=Dn,\quad y_{ab}=y_{an}+y_{nb}-y_{nn}.
\]
If y has a zero at (e,f), then \(y_{ab}=y_{af}+y_{eb}\) is a nonnegative additive representation.

## Why it works

CHECKED. Expand the equality. Each lower digit is \(y_{ab}-y_{an}-y_{nb}+y_{nn}\) of modulus ≤2D<Q. Reduce modulo Q and divide in succession. The leading coefficient then gives the total. The geometric sum of lower powers is <Q^h. For n agents whose matrices sum to D entrywise, merely requiring ≥ suffices by summing. Even a perturbation of each inequality by less than one unit cannot hide an integer deficit.

## Limits

Exact rational granularity is essential. Bit length grows as n² log Q. In equal sharing up to k take D=lcm(1,…,k). If n>k every normalized matrix y/D has a zero because positive entries are ≥1/k.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. Continuous Haar integrals lack the exact discrete budget.
- Maximin share with bounded sharing (2026-12-26) — PROVED in the source for nonexistence at n≥(k+1)². ARGUED, open for sharpening the threshold by adding more balanced constraints.
