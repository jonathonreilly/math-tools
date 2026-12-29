---
name: Removing bad leading coefficients at all chosen local roots
does: Normalize the first nonzero Taylor coefficient simultaneously at every prime without changing root multiplicities.
use_when: A progression induction needs constants depending on polynomial degree and loses them at finitely many bad primes.
kind: algebraic
field: Additive number theory
status: proved
checked: Codex checked local valuations, integrality, progression sign and inheritance by substitution.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-power-saving-for-intersective-polynomial-differences-with-an-exponent-depending-only-on-the-degree-October-5-2026/power-saving-intersective-polynomial-differences.pdf (§2, normalization and auxiliary polynomials) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-power-saving-for-intersective-polynomial-differences-with-an-exponent-depending-only-on-the-degree-October-5-2026/build/manuscript/sections/local.tex#L17-L175
found: 2026-12-28
---

## Statement

PROVED. Let \(h\in\mathbb Z[x]\) have degree \(k\ge1\), positive leading coefficient and a root modulo each positive integer. Choose a root \(z_p\in\mathbb Z_p\) for each prime (compatible roots exist by finite branching). Let \(m_p\) be its multiplicity and \(v_p\) the valuation of the coefficient of \(X^{m_p}\) in \(h(z_p+X)\). Over primes with \(v_p>0\) put
\[
 D_0=\prod p^{v_p+1},\qquad M=\prod p^{(v_p+1)m_p+v_p}.
\]
Choose \(-D_0<r\le0\) congruent to \(z_p\) modulo \(p^{v_p+1}\) there. Then \(g(x)=h(r+D_0x)/M\) is integral of degree \(k\) with roots \(w_p=(z_p-r)/D_0\in\mathbb Z_p\) and first nonzero Taylor coefficients units at all these roots. Positive integer arguments map to positive integer arguments.

## Why it works

Factor \(h\) into powers of distinct primitive irreducibles and a content. Outside primes dividing the content or nonzero pair and derivative resultants, the vanishing factor has simple reduction and the others are units. This makes the products finite. At a bad prime the new coefficient of order \(m_p\) has valuation zero, and every higher order \(j\) has valuation at least \((v_p+1)(j-m_p)-v_p\ge1\). Translate back in \(\mathbb Z_p\). Integrality at every prime gives integer coefficients.

CITED construction of Lucier, verified in the manuscript. Define \(\lambda(p)=p^{m_p}\) completely multiplicatively. Take \(r_l\in(-l,0]\) matching the new roots to the prime powers of \(l\) and \(g_l(x)=g(r_l+lx)/\lambda(l)\). The order-\(m_p\) coefficient picks up \(l^{m_p}/\lambda(l)\), a unit at \(p\). Since \(r_{lD}=r_l-il\) with \(0\le i<D\), \(g_l(Dx-i)=\lambda(D)g_{lD}(x)\).

## Limits

Partition the original set into progressions of step \(M\) to transfer avoidance back. Constants can depend on \(h\). This preprocessing does not preserve prime arguments. For example \(h(x)=4(x-1)\) gives \(D_0=8,r=-7\), so \(x=2\) maps to \(9\). The prime companion keeps the affine argument explicitly. The degree-only analytic thresholds were not rederived.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, no direct use. The unit normalization depends on a fixed polynomial with finitely many bad primes.
- Polynomial Szemerédi bounds (2026-12-28) — ARGUED, untested. For a family first check whether one progression and a common output division normalize every member. Different local multiplicities can prevent this.
