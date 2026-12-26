---
name: Valuation tails from a unit in every projection
does: Normalize local containment weights exactly and bound their large-norm tail without independence of component valuations.
use_when: A full additive submodule is averaged over unit translates inside a product of local rings.
kind: counting
field: Arithmetic dynamics
status: proved
checked: CHECKED by Codex via the scalar cyclic subgroups in the reduction images and the resulting geometric series. No replay of zeta estimates or rigidity.
source: Packets, containment probabilities https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Equidistribution-of-Prime-Degree-Torus-Packets-with-Arbitrary-Local-Type-September-24-2026/build/packets.tex#L144-L182 | Uniform local weights https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Equidistribution-of-Prime-Degree-Torus-Packets-with-Arbitrary-Local-Type-September-24-2026/build/local.tex#L1-L97 | Weighted ideal intervals https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Equidistribution-of-Prime-Degree-Torus-Packets-with-Arbitrary-Local-Type-September-24-2026/build/analytic.tex#L104-L189 | Ordinary vectors, order version https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Equidistribution-of-Primitive-Quartic-Torus-Packets-for-Arbitrary-Orders-October-5-2026/build/manuscript/ordinary.tex#L155-L267
found: 2026-12-26
---

## Statement

PROVED. At finitely many rational primes \(p\in S\), let \(R_p=\prod_i R_i\) be products of integer rings of finite extensions of \(\mathbb Q_p\), with ramification and residue degrees \(e_i,f_i\), \(\sum e_i f_i=n\). Use uniformizer valuations. Let \(L_p\) be a full \(\mathbb Z_p\)-submodule of index \(q_p>1\), with \(R_p L_p=R_p\). Set \(q=\prod q_p\), \(Z=\prod_{p,i}(1-p^{-f_i})^{-1}\). For a tuple \(k=(k_{pi})\ge0\) set \(d=\prod p^{\sum_i f_i k_{pi}}\). Let \(P(k)\) be the product over \(p\) of the probabilities that a fixed point of the prescribed valuations lies in \(uL_p\) for Haar-uniform \(u\in R_p^\times\). Then for \(s=1/(2n)\) and every \(\epsilon>0\)
\[
 \sum_k P(k)/d=Z/q,\quad
 \sum_k P(k)d^{s-1}\ll_{n,\epsilon}q^{-1+\epsilon},\quad
 \sum_{d>Q^{1/8}}P(k)/d\ll_n q^{-1}Q^{-s/16}\quad(Q\ge q).
\]

## Why it works

Unit action is transitive on each shell. Additive Haar mass of the shell in the product is \(1/(Zd)\), and its fraction in the modules is \(P(k)\). For the moment, a uniform point of \(L_p\) has uniform image modulo each component ideal \(\mathfrak p_i^k\). The image contains scalar multiples of a unit and therefore at least \(p^{\lceil k/e_i\rceil}\) elements. Thus \(J=\max_i\lceil v_i/e_i\rceil\) satisfies \(P(J\ge a)\le np^{-a}\) for positive integers \(a\). Bound the local norm by \(p^{nJ}\). Its \(s\)-moment is at most \(1+n/(\sqrt p-1)\). Multiply these factors and \(Z/q\), absorbing the large prime factors individually into \(p^\epsilon\) since \(\prod p\le q\). Use \(\epsilon=s/16\) for the tail.

In the ideal count the coprime part loses exactly the Euler product \(Z\) in its upper bound. Retaining it through the convolution cancels the shell normalization. CITED in that application are Stark's exceptional-zero results and a uniform form of Shiu's inequality.

## Limits

A single simultaneous unit in the module is unnecessary. For a diagonal congruence submodule \(x\equiv y\bmod p^h\) in \(\mathbb Z_p^2\), simultaneous divisibility by \(p^a\), \(a\le h\), costs \(p^{-a}\), illustrating the error of multiplying marginal tails. Without the span condition a projection can be trapped arbitrarily deep. Odd prime degree is used downstream, outside this local estimate.

## Tried on

- Yang–Mills (2026-12-26, ARGUED, no direct use). The Wilson density on compact link groups supplies neither these additive finite images nor a full-span module. A marginal small-ball bound alone would still leave propagation untreated.
- Higher-degree torus-packet equidistribution (2026-12-26, ARGUED, open). Apply to arbitrary local types in composite degree. Test first for an exceptional quadratic subfield and proper positive-entropy block orbits, neither excluded by the tail estimate.
