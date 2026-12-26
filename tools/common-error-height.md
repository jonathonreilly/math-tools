---
name: One polynomial error controlling every height
does: Convert additive indices into an integer solution by forcing the radicals of all representations to divide the same error to high order.
use_when: The available integer-valued map is injective and additive but its multiplicativity is unknown.
kind: logic
field: Diophantine geometry and model theory
status: proved
checked: Codex reconstructed the transfer, the exponent balance and the final use of injectivity. The geometric and elliptic inputs are separate.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Hilberts-tenth-problem-over-the-rational-numbers-October-6-2026/main.pdf §§2.5–2.7, especially the height contradiction
found: 2026-12-26
---

## Statement

**PROVED** The following gives the implication used in §2.7. Work in an elementary extension of the usual arithmetic structure with rational, integer and real sorts, prime valuations, height, and finite products. Let \(R\subset{}^*\mathbb Q\) be a unital subring, \(\eta:R\to{}^*\mathbb Z\) an additive injection with \(\eta(1)=1\), and \(a\in R^n\) a zero of an ordinary integral polynomial \(f\) of degree \(D\ge1\).

Fix ordinary \(c,H>0\) and integer \(K\ge cD\). Require the following.

1. Every \(A\in R\) is the sum of at most three ambient rational slopes \(s\). Each of these has an internal positive squarefree integer \(M_s\) with \(h(s)\le H M_s^c\), for logarithmic height \(h\).
2. For every ambient prime \(q\mid M_s\), all \(a_j,\eta(a_j)\) are integral at \(q\) and congruent in pairs modulo \(q^K\).
3. Each nonzero \(a_j\) has an associated number \(x_j=(r_0+\sqrt2\,r_1)/r_2,\ r_i\in R,\ r_2\ne0\), with absolute logarithmic height \(h(x_j)\ge c_0|\eta(a_j)|^2-C_0\) for fixed ordinary \(c_0>0,\ C_0\ge0\).

Then \(f\) has an ordinary integer zero.

## Why it works

**CHECKED** Put \(B=\max(1,\max_j|\eta(a_j)|)\) and \(\delta=f(\eta(a))\). If \(\delta=0\), transfer the existential sentence back to the ordinary integers. Otherwise \(0<|\delta|\le C_fB^D\). At every prime above, \(v_q(\delta)\ge K\) by substitution into the same \(f\). For **each** slope, transfer squarefree divisibility to get \(M_s^K\mid\delta\). This step needs only the now internal assertion about all primes dividing that slope's radical. Choices of local witnesses made one prime at a time can be external.

Thus \(h(s)\le H C_f^{c/K} B^{Dc/K}\ll B\) and \(h(A)\le\sum h(s)+\log3\ll B\) uniformly over the whole ring. Apply this to the three \(r_i\) for a maximizing coordinate. Height inequalities give \(c_0 B^2\le O(B)+C_0\) when \(B>1\). Hence \(B\) is bounded by an ordinary constant. Every index in that interval is ordinary, and \(\eta(n)=n\) for ordinary integers. Injectivity gives \(a_j=\eta(a_j)\), contradicting the nonzero error.

## Limits

The quadratic growth comes from **CITED** canonical height for multiples of one nontorsion point on a fixed elliptic curve. It would suffice to beat the upper exponent \(Dc/K\) strictly. Constants in the representations must be independent of \(A\). Separate errors for different \(A\) could grow without bound. The paper includes every ordinary precision in its theory, so an algorithm need not know \(c\).

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), no direct use seen. A small real error has no prime divisibility. For Hilbert’s tenth problem over other global fields first test whether one error bounds all coordinates of a superlinear height amplifier, including denominators.
