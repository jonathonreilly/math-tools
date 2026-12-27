---
name: Detecting branch units from total valuations near the boundary
does: Combine an aggregate valuation at deep characters with one interior unit on each branch to rule out hidden degrees and denominators.
use_when: Product information is available at high conductor but individual values are known only near the origin.
kind: rigidity
field: Iwasawa theory
status: proved
checked: Codex checked the valuation minimum and the independent failure examples. Horizontal regularity, specialization and norm calculations are not verified.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/Artin-twists-and-the-equivariant-Birch-and-Swinnerton-Dyer-conjecture-December-25-2026/build/main.tex#L8897-L8984 (Artin twists, §17, branch generators and lines 9436–9495)
found: 2026-12-27
---

## Statement

**PROVED.** Let \(p\) be a prime, \(v_p(p)=1\), and \(0\ne f_i\in\mathbb Z_p[[U]][1/p]\) for a finite list. Assume each has a unit value at some \(u_i\in p\mathbb Z_p\). Suppose for arbitrarily large \(j\), with \(\zeta_j\) a primitive \(p^j\)-th root of unity,
\[
 \sum_i v_p(f_i(\zeta_j-1))=0.
\]
Then every \(f_i\in\mathbb Z_p[[U]]^\times\).

## Why it works

**CHECKED.** By Weierstrass preparation write \(f_i=p^{\mu_i}h_i P_i\) with integral \(\mu_i\) of either sign, \(h_i\) a unit and \(P_i\) monic of degree \(d_i\) with all lower coefficients in \(p\mathbb Z_p\). At \(e_j=(p-1)p^{j-1}>\max d_i\) the leading term uniquely has minimum valuation \(d_i/e_j<1\). Thus \(e_j\sum\mu_i+\sum d_i=0\) for unbounded \(e_j\). Both sums vanish. Each degree vanishes by nonnegativity. The interior unit gives each \(\mu_i=0\). Two distinct sufficiently deep tests suffice if a degree bound is known.

## Limits

Interior tests alone miss \((p+U^2)/p\). The total alone misses \(p,p^{-1}\). Arbitrary fractions can have negative degree contributions. **CITED** the paper first removes horizontal denominators. The elliptic BSD companion supplies higher-value tests using III, and general BSD supplies leading coefficients for the norm calculation. At two the sign quotients are treated separately. The argument does not glue them integrally.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), no direct use.** Test any proposed analogue for a nonnegative *integer* degree with an affine valuation law. A real log ratio allows cancellation of either sign.
- **ARGUED · Equivariant Iwasawa main conjectures, open.** Seek norm and branch tests after proving regularity. Noncommuting determinants and integral gluing are additional issues.
