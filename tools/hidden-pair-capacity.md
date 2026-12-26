---
name: Hidden entropy from fair pair capacity
does: Force a large total of two-point submeasures from unresolved entropy and slow sumset growth.
use_when: An arbitrarily small separation between atoms makes a fixed refinement depth useless.
kind: bound
field: Fractal geometry and entropy
status: proved
checked: Author of this entry checked flag conditioning, the random-cut constant and the scale sum by hand.
source: §3 finite-law estimate https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-entropy-rate-dimension-formula-for-self-similar-measures-on-the-line-September-24-2026/build/sections/pairs.tex#L14-L227 | §4 conditioning https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-entropy-rate-dimension-formula-for-self-similar-measures-on-the-line-September-24-2026/build/sections/types.tex#L134-L179 | §4 sumsets https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-entropy-rate-dimension-formula-for-self-similar-measures-on-the-line-September-24-2026/build/sections/types.tex#L259-L312
found: 2026-12-22
---

## Statement

**PROVED.** Use bits. For a probability \(\nu\) of finite support \(F\subset\mathbb R\), let \(c_\ell\) maximize \(\sum w_{\{x,y\}}\) over nonnegative weights on unordered pairs in \(2^{-\ell}\le|x-y|<2^{1-\ell}\) with \(\sum_{e\ni x}w_e\le2\nu(x)\). For integer \(k\ge1,\ \rho>0,\ X\sim\nu\),
\[
 k[H(X)-H(\lfloor X/\rho\rfloor)]\le
 \log_2|kF|+60000k^4\sum_{2^{-\ell}\le2\rho}c_\ell,
\]
where \(kF\) is the set of sums of \(k\) elements with repetition. Capacities are optimized separately in each band.

## Why it works

**PROVED.** Reveal the sum \(Y\) of \(k\) independent draws after their width-\(\rho\) cells. Refine all parents recursively at \(r_h=\rho4^{-h}\). Split a parent into the nearest integer to its length divided by \(r_{h+1}\) equal parts, then jitter each internal cut uniformly by at most \(r_{h+1}/10\). Lengths stay between half and twice the nominal width. Stop once cells separate the support.

**CHECKED.** Given parent cells, before observing \(Y\), the draws remain independent. Let \(a\) be the least distance from any conditional mean to its own new cuts. Flag deviations at least \(a/(4k)\), with sum of flag probabilities \(t\). Two or more flags have probability \(q\le\min(t,t^2)\). If a child label differs from its mean's and there is at most one flag, the sum must deviate by at least \(a/2\). This latter event is already known from \(Y\) and has probability at most \(t\). Only the multiple-flag event costs binary entropy. Thus the residual child entropy is at most \(3\sqrt q+3k(q+t)\le9kt\).

At most \(7k\) cuts have density bounded by \(20/r_h\), so a deviation \(u\) is flagged with cut probability at most \(1120k^2u/r_h\). Replace mean deviation by independent within-cell pair distance by Jensen. The resulting symmetric coupling has both marginals \(\nu\), so its band mass is admissible. Each level costs at most \(20160 k^4\sum_{2^{-\ell}\le2r_h}(2^{-\ell}/r_h)c_\ell\). Each ratio series sums to at most \(8/3\), yielding the claimed constant.

**PROVED.** For independent symbols among \(m\) affine contractions of the line, conditioning on counts in each of \(n\) blocks of length \(b\) fixes signed slopes at cost at most \(nm\log_2(b+1)\) bits. Thus translation identifies the complete map, even with collisions. Its conditional support satisfies \(\log_2|kF|\le nm^b\log_2(k+1)\) by counting digit multiplicities per block. Choose \(k\) after \(b\) to exploit a linear entropy deficit.

## Limits

**ARGUED.** Finite support is used to stop. The argument gives no effective last scale. A two-atom law of masses \(p,1-p\) has just one nonzero capacity \(2\min(p,1-p)\), regardless of spacing. General noncommuting maps lose the digit count.

## Tried on

- ARGUED · Yang–Mills (2026-12-22) — No direct use seen. Check the sumset growth of any proposed discretized scalar block observable before attempting a transfer. Generic continuous link variables lack the finite alphabet and fixed slopes.
