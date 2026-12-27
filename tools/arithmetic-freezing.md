---
name: Freezing denominators and calibrating an affine drift
does: Converts one-sided divisibility, local constancy at bad primes and a real limit into exact values along a progression.
use_when: Only one direction of a divisibility conjecture is available for a family of rational ratios and a single reference has stronger control.
kind: rigidity
field: Arithmetic geometry and p-adic interpolation
status: proved
checked: CHECKED by hand here, including the localized determinant argument and calibration. No verification of the global divisibility, regulator or primitivity theorems.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/The-strong-Birch-and-Swinnerton-Dyer-conjecture-for-elliptic-curves-over-Q-December-25-2026/build/main.tex#L12403-L12468 (§17, fullness and denominators, §§18–19, especially L13264–13338)
found: 2026-12-27
---

## Statement

**PROVED, abstracted from §§17–19.** Let \(q_i(n)>0\) be finitely many rational sequences on an integer progression \(n=n_0+km\), \(m>0,\ k\ge0\). Suppose \(v_p(q_i(n))\ge0\) outside a fixed finite set \(\Sigma\). For each \(p\in\Sigma\) and \(i\) assume \(v_p(q_i(n))=v_p(q_i(n_0))\) on a subprogression through \(n_0\). If \(q_i(n)\to1\), all are exactly 1 on a common progression after finitely many terms.

Variant with a shared unknown \(\rho\). Suppose instead \(\log q_i(n)-(2n+1)\rho\to0\), and for a reference index all valuations outside \(\Sigma\) are zero. Then \(\rho=0\) and the same conclusion holds. One can also apply the first assertion to ratios of two values whose unknown terms cancel, provided the **ratio** satisfies the valuation assumptions.

## Why it works

**CHECKED.** Take the least common multiple of the finitely many steps. On that progression a common denominator divides
\[
 b=\prod_{p\in\Sigma}p^{\max(0,\max_i -v_p(q_i(n_0)))}.
\]
The reference is constant there by unique factorization and positivity. Its affine log discrepancy tends to zero, forcing zero slope. Now \(|q_i-1|<1/b\) suffices. For a reflected harmonic discrepancy the [sampling theorem](harmonic-samples.md) can then recover **all** regular weights.

**PROVED, the less automatic part.** To justify local constancy, take a two-term complex of finite free modules \(R^{s+d}\to R^s\) over a local domain. Suppose the map is generically onto, with \(d\) kernel vectors independent modulo the maximal ideal. If their generic wedge, viewed in \(\det R^{s+d}\otimes(\det R^s)^{-1}\) over the fraction field, extends regularly, they span the specialized kernel and the specialization is onto. Indeed the vectors complete to a basis by a unit minor. The differential is \((0\mid B)\). Lifting a target basis introduces \(B^{-1}\), so the coordinate is \(\pm1/\det B\). Regularity forces a unit. This prevents a hidden jump of cohomology where valuations are to be frozen. A nonzero regular coordinate varying continuously in a p-adic family then has constant valuation nearby. Fix the torsion branch as well as p-adic precision, using a multiple of \(p-1\) for odd \(p\) or of two at 2, times a large p-power.

**CITED.** §17 uses the paper's modular marks, one-sided cyclotomic divisibility from the Kato argument, and stronger primitivity for \(E_*:y^2=x^3-x\) from the CM argument. Companion [IV], *Periods, heights and regulators*, §§86 and 91 relates marks, finite volumes and the common drift. §18 works relatively. §19 removes the drift absolutely.

## Limits

**CHECKED.** The sequence \((n+1)/n\) converges but has moving bad primes. Even one bad prime can defeat rounding if its denominator exponent grows, as for \(1+2^{-n}\). Integrality without a calibrated reference allows \(q(n)=2^{2n+1}\) and nonzero drift. A regular **multiple** of the generic wedge could hide the pole.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), failed for direct rounding.** Wilson partition ratios at real coupling have no supplied rational lattice. Even an integer expansion after truncation needs a denominator bound uniform along samples or an error below its reciprocal. Compute how the denominators grow under a single gluing before using this idea. The continuous dependence on coupling rules out a nonconstant family of rational values on an interval.
- **ARGUED · Equivariant Tamagawa number conjecture (2026-12-27), untested.** Test one-sided divisibility on a weight branch with a primitive comparison motive. Failure of regularity or independence at the first mark blocks the argument.
