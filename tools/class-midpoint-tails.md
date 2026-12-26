---
name: Exponential tails from classwise midpoint closure
does: Upgrades central mass in each of finitely many classes to all moments even when rounded midpoints leave their class.
use_when: Arithmetic lift constraints break global midpoint convexity but compatible pairs can still be averaged.
kind: concentration
field: Discrete probability
status: proved
checked: CHECKED by Codex by the edge parity calculation, shell widths and first small-shell argument. The one-dimensional entropy inequality is cited.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Gaussian-free-field-limits-of-weighted-integer-Lipschitz-heights-October-6-2026/paper.pdf §3, weighted midpoint amplification | https://github.com/openai/math/blob/25d68c071b/preprints/The-Gaussian-free-field-limit-of-integer-Lipschitz-heights-with-two-arc-boundary-data-October-6-2026/paper.pdf §4, uniform-array version
found: 2026-12-22
---

## Statement

**PROVED.** Let \(\mu\) be a finitely supported probability on \(\mathbb Z^n\), partitioned on its support into at most \(J\) classes. For any \(s,t\) in one class require the coordinatewise lower and upper integer midpoints \(m_\pm\) to satisfy \(\mu(m_-)\mu(m_+)\ge\mu(s)\mu(t)\) on the full support. Let \(Y\) be linear with coefficient \(\ell^1\) norm at most \(A\). Suppose \(M>0,\ M\ge A/2\) and each class contains **unconditional** mass at least \(c>0\) in \(|Y|\le M\). Then for \(L=3+\lceil4J/c\rceil\),
\[
 \mu(|Y|>tM)\le4\exp[-(\log 2)2^{-L-1}t]\quad(t\ge0).
\]
Consequently \(\|Y\|_p\le C(J,c,p)M\) for every finite \(p\ge1\).

## Why it works

**CITED.** The discrete midpoint inequality of Klartag–Lehec and Gozlan–Roberto–Samson–Tetali gives \(\sum f\sum g\le\sum u\sum v\) for nonnegative finite arrays satisfying \(f(s)g(t)\le u(m_-)v(m_+)\). The paper derives the zero-weight version from the entropy inequality and tensors by partial summation.

**CHECKED.** Write \(p_j=\mu(Y/M\in[2^j-4,2^{j+1}+4])\). Pick a class carrying at least \(p_j/J\) of that shell and pair with its central part. Both outputs lie in shell \(j-1\) since half the width allowance, the central contribution and rounding give \(2+1/2+1<4\). Using the whole previous shell as both target arrays gives \(p_j\le(J/c)p_{j-1}^2\). Shells \(j\ge4\) overlap at most twice, so some \(4\le j\le L\) has \((J/c)p_j\le1/2\). Iterate, sum the double-exponential series and repeat for \(-Y\).

For integer Lipschitz arrays with fixed pins and weight \(x^{\sum|\nabla h|}\), \(0<x\le1\), each edge's two new differences are the nearest integer halves of the sum of the old differences. Their total absolute value is no larger. Extra constraints need only hold in the **union** of output classes.

## Limits

The rate deteriorates exponentially in \(J/c\). Global central mass alone allows a distant singleton class. For example equal atoms at 0 and \(N\) in distinct classes obey the pair condition inside each, with no uniform tail at scale one.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, untested.** Consider integer flux expansions only after checking sign and midpoint admissibility. Even the constraint of even flux loses closure on the pair 0 and 2. A repair with one class per microscopic parity pattern can cost exponentially many classes, defeating a uniform estimate.
