---
name: Testing a descended trace obstruction on the full cusp lattice
does: Exclude all compatible level-two newforms by one stacked kernel test per weight over a finite field.
use_when: Descent gives allowed Frobenius traces but the newspace or its coefficient fields are expensive to construct.
kind: computation-to-proof
field: Arithmetic geometry
status: proved
checked: CHECKED by hand, trace recurrence, saturation and truncation length, no prime table replay
source: https://arxiv.org/pdf/2612.35775v1 §6, Proposition 6.9 and Appendix A, pp. 12–15 and 18–20
found: 2026-12-26
---

## Statement

PROVED ([Propositions 6.9 and A.6](https://arxiv.org/pdf/2612.35775v1#page=14)). Fix prime \(r\ge5\), even \(8\le k\le r+1,\ k\ne12\), and finitely many odd primes \(q\ne r\). Let \(f_q\) be least positive with \(q^{f_q}=\pm1\bmod r\). Set \(B_0=2,B_1=X,B_j=XB_{j-1}-DB_{j-2}\), and choose allowed sets \(C_q\subset\mathbb F_r\). Form
\[
 P_q(X)=\prod_{c\in C_q}(B_{f_q}(X,q^{k-1})-c).
\]
On the full integral weight-\(k\) cusp lattice of \(\Gamma_0(2)\) reduced modulo \(r\), test
\[
 \ker(U_2^2-2^{k-2}I)\cap\bigcap_q\ker P_q(T_q)=0.
\]
If zero, no normalized characteristic-zero level-two newform with trivial character can have reduced base-change traces in every \(C_q\) at a common prime over \(r\). For the paper's Legendre test take both signs of \(B_{f_q}(a,q)\) for \(a=\pm(q+1)\) and for \(a=q+1-\#E(\mathbb F_q)\), counting infinity on \(E:y^2=x(x-1)(x-(1+u^r)^{-1})\) for each nonzero \(u\) with \(1+u^r\ne0\).

## Why it works

CHECKED \(B_j\) sums the \(j\)-th powers of the two Frobenius roots. A cyclotomic twist contributes at most a sign after raising to \(f_q\). The integral newspace is saturated by intersection with a characteristic-zero subspace. Its reduction injects into the full lattice, and first coefficient one prevents zero reduction. CITED the local newform equation gives the \(U_2\) constraint. A common vector over an extension forces a common vector over the base by rank.

For implementation put \(d=\lfloor k/4\rfloor-1\), \(A=2E_2(2z)-E_2(z), D=\eta(2z)^{16}/\eta(z)^8,\ F=\eta(z)^8\eta(2z)^8\). Use \(FA^{(k-8)/2-2j}D^j,\ 0\le j<d\) with leading powers \(j+1\). The valence bound gives completeness. CHECKED truncate through \(\max(2,q)d\) for each prime. Coefficient \(n\) becomes \(a_{2n}\) for \(U_2\), \(a_{qn}+q^{k-1}a_{n/q}\) for \(T_q\), with nonintegral indices zero.

## Limits

A surviving vector need not lift. CITED modularity and local input are separate. The paper reports finite computations in Proposition 7.1. I did not run them or verify those cases in Lean.

## Tried on

- Generalized Fermat equations (2026-12-26) — PROVED reduction after cyclic descent and a change of residual prime in §6. For a new signature first test whether the residual trace sets omit any eigenvalues.
- Yang–Mills (2026-12-26) — ARGUED no integral Hecke action or compatible trace sets seen.
