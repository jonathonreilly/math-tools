---
name: Transferring an XOR bound by balanced interpolation
does: Extend an interpolable one-set to a balanced function and charge the discarded points block by block.
use_when: A balanced correlation estimate is available but the desired Boolean function is slightly sparse.
kind: comparison
field: Algebraic complexity
status: proved
checked: I checked self-duality and conditioning, not the cited versatile-function inequality.
source: https://arxiv.org/pdf/2612.35847v1 Theorem 6.1, pp. 44–45
found: 2026-12-26
---

## Statement

**PROVED.** Let \(m=2r+1\), \(K\) any field, \(A\subseteq\{0,1\}^m\), \(a=|A|/2^m\). Assume degree-\(\le r\) multilinear polynomials over \(K\) interpolate every function on \(A\). For \(t\ge1\) independent uniform blocks and a polynomial \(P\) over \(K\) of total degree \(\le d\), \(d\ge0\), Boolean-valued on the cube,
\[
 \left|\mathbb E(-1)^{P+\sum_i1_A(x_i)}\right|
 \le\min(1,1-2a+4d/\sqrt m)^t .
\]
The exponent is read as parity of Boolean outputs.

## Why it works

**CHECKED.** Extend the independent evaluations on \(A\) to a basis indexed by \(E\), \(|E|=2^{m-1}\). The degree-\(r\) space is self-orthogonal for the signed pairing with weights \((-1)^{|x|}\). Products have degree below \(m\), so each monomial misses a coordinate. A vector vanishing off \(E\) must then vanish on \(E\) by interpolation. Thus the complementary evaluations form a basis too.

**PROVED with CITED input.** For \(h=1_E\) the cited balanced-function bound on \(s\) blocks is \((4d/\sqrt m)^s\). Expand \((-1)^{1_A}=(-1)^h+2\,1_{E\setminus A}\). Condition on every block carrying a correction. The restricted polynomial stays admissible. Each correction costs \(1-2a\) by independence. The binomial sum gives the claim, including the empty subset term.

## Limits

**ARGUED.** Useful only if \(4d/\sqrt m<2a\). Boolean output, odd block length and the uniform product measure matter. The general binomial transfer itself works with any balanced estimate stable under restrictions.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No direct use. Conditioning neighboring blocks changes the law of the remaining blocks. Testing a single cross-boundary plaquette already reveals that dependence.
