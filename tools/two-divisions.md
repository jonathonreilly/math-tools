---
name: Dilation and row division for a growing shift
does: Convert an amplified correlation both to the original shift and to fixed-step graphs on residue rows.
use_when: The shift shares a large modulus with the row spacing and the observable is completely multiplicative.
kind: comparison
field: Analytic number theory
status: proved
checked: CHECKED by Codex on the character difference, partial dilation terms and row-coordinate substitution.
source: https://hexagonmath.org/pdf/2612.08165v1 pp. 5–11, (5)–(7), (15)–(24), Propositions 5.1 and 6.1
found: 2026-12-26
---

## Statement

PROVED identities. Let \(q\) be prime, \(f\) completely multiplicative, zero at multiples of \(q\) and of modulus one elsewhere. For coprime positive \(b,d\) prime to \(q\) with \(d\) squarefree, set \(A_d(n)=\prod_{p\mid d}(1_{p\mid n}-1/p)\). For \(T>0\),
\[
\sum_{n\le T}1_{b\mid n}A_d(n)f(n)\overline{f(n+qbd)}
=\sum_{z\mid d}\frac{\mu(z)}z
  \sum_{v\le Tz/(bd)} f(v)\overline{f(v+qz)}.
\]
On each row \(n=r+qm\), the same original shift becomes \(bd\) in \(m\), and every \(p\mid bd\) tests \(m\equiv-rq^{-1}\pmod p\).

PROVED reduction. For \(\lambda(n)=(-1)^{\Omega(n)}\), let \(Q(n)=(n^{q-1}-1)/q\bmod q,\ f_c(n)=\lambda(n)\exp(2\pi i cQ(n)/q)\) off multiples of \(q\), zero otherwise. If \(R=q^{-1}\max_c|\sum_{1\le n<q} f_c(n)\overline{f_c(n+q)}|=o(1)\), both Liouville signs occur in each nonzero class by \(O(q+q^2R)\).

## Why it works

CHECKED. Choose the reciprocal factors indexed by \(z\). Substitute \(n=(bd/z)v\) and cancel the common phase. For \(z=1,\ qe^{-\eta}<T/(bd)\le q\) the normalized inner average differs from the target by \(O(\eta+1/q)\). The other terms require cancellation over \(z\).

Binomial expansion gives \(Q(n+q)-Q(n)=-n^{-1}\bmod q\). Thus the conjugated product encodes the inverse phase. If a sign is missing in class \(a\) through \(2qD\) for \(D<q\), compare \(dn\) with \(d(n+q)\) for \(n\equiv a/d,\ 1\le n<q,\ d\le D\). All sign products are one. Weight by a fixed smooth nonnegative bump on \(d/D\in(1/2,1)\). Its normalized discrete Fourier coefficients have bounded sum of moduli by two differences. Substitute \(d=a/n\) in each phase to get \(D\lesssim qR\) for sufficiently large \(D\).

## Limits

The identities and sign reduction are unconditional. The paper's logarithmic saving is conditional on Dirichlet GRH and CITED graph estimates. Row positions permute individual residue tests but do not give independent origins. I did not verify the circuit comparison or moving-shift estimates.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use. Trace characters of products do not factor under a common dilation as the scalar phase does here.
- Two-point Chowla problem (2026-12-26). ARGUED. Test the moving-shift remainder first. The fixed-step graph bound alone gives no cancellation for the reciprocal-factor terms.
