---
name: Averaging large fibers over downsets of sorted cuts
does: Control the codimension of a squared space of forms by an average fiber bound.
use_when: Sorted monomials split by alternating positions but a cap creates large fibers.
kind: counting
field: Commutative algebra
status: proved
checked: CHECKED by Codex on the alternating split, deletion coupling and the tail-mean formula.
source: https://hexagonmath.org/pdf/2612.08168v1 pp. 6–11, (3.1)–(3.2), Theorem 4.1 and Proposition 5.1
found: 2026-12-26
---

## Statement

PROVED. Let \(m,e\ge0,h\ge1\) be integers, \(T=2e+h,\ N_s(v)=\binom{v+s}s,\ C_s(v)=\{0\le c_1\le\cdots\le c_s\le v\}\) with integer entries. For \(P(c)_i=\min(e,\lfloor c_i/2\rfloor)\) and any coordinatewise downset \(D\subseteq C_m(e)\),
\[
 |P^{-1}D|\le\max\{2^m,N_m(T)/N_m(e)\}|D| .
\]
Consequently for a polynomial ring in \(m+1\) variables over a field and a linear space \(W\subseteq R_e\) of homogeneous forms, \(\operatorname{codim}_{R_T}(W^2R_h)\) is at most the same factor times \(\operatorname{codim}_{R_e}W\). Products mean spans.

## Why it works

Compress leading monomials simultaneously along two-variable fibers toward the lower-index variable. Each output fiber becomes nested initial intervals so the sumset cannot grow. A sorted word has cuts counting letters \(\le i\). The compressed set is an upset. Ignore the final \(h\) letters and split alternating positions. The even cuts are \(P(c)\) and the odd ones dominate them.

CHECKED. In the target section with exactly \(t\) zeros, delete a uniformly chosen positive occurrence from a uniform tuple and prepend a zero. A shorter tuple of multiplicities \(r_i\) has incoming weight \(\sum_{i=1}^e(r_i+1)\), constant. Membership in a downset can only increase. The occupied fractions thus mix upper tails with nonnegative coefficients. On targets with at least \(j\) zeros the mean fiber size is
\[
 [N_{m-j}(T)+jN_{m-j}(T-1)]/N_{m-j}(e).
\]
The first \(j\) cuts lift to zeros and ones, with only the all-zero choice leaving the rest unrestricted. The paper inducts on the positive remainder and uses unimodality of the exact-section means to reduce any excess to one of the first three tails (pp. 9–10).

## Limits

The pointwise bound fails already for \(m=1,h>1\) at the cap for suitable \(e\). I did not check every parameter inequality in the three-tail reduction. The Hilbert series application additionally uses the [annihilator dimension count](annihilator-derivations.md) of §2.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use. Coordinate compression need not preserve gauge constraints.
- Fröberg's conjecture below the stated count (2026-12-26). ARGUED, open. Test rank-specific downsets of complementary kernels before trying to replace \(2^m\) by a smaller universal constant.
