---
name: Removing a cutoff-dependent prefactor by time doubling
does: Converts an asymptotic rate for each reflected word at each cutoff into a common physical-time norm contraction.
use_when: The amplitude can diverge with the word or mesh but the rate survives and the state admits arbitrarily long times.
kind: decay-and-gaps
field: Constructive field theory
status: proved
checked: CHECKED by Codex — dyadic iteration and order of limits by hand, finite two-time implication in the Lean 4.36.0 kernel
source: https://github.com/marikgoldstein/qed3-mass-gap/blob/ae798153b56caf21b5efdfac843fa8aeece07744/paper/mass_gap_abelian_higgs_3d.pdf §2 (2.4), Appendix B.3–B.4 pp. 61–62
found: 2026-12-26
---

## Statement

PROVED in the paper's setting. Take a common physical shift $s>0$. In each translation-invariant reflection-positive infinite-time state $N$, let $a_N$ be a positive-time word with its expectation subtracted. Write $f_N(t)=\langle a_N,T_ta_N\rangle_N$ for its reflected correlation in the positive semidefinite form. Translations are symmetric and compose on positive times. Suppose for all integers $j\ge1$
$$|f_N(js)|\le K_{N,a}e^{-mjs},\qquad m>0$$
with the same $m$ for all words and cutoffs. Then $|f_N(s)|\le f_N(0)e^{-ms}$. If these two matrix elements converge on a linear set of word sequences representing a dense subspace of the limiting vacuum complement, with $T_s=e^{-sH}$ there for self-adjoint $H\ge0$, then $H\ge m$ on that complement. Here $m$ is in physical units, the paper's $m/\delta_0$.

## Why it works

CHECKED. Symmetry and Schwarz give $|f_N(t)|^2\le f_N(0) f_N(2t)$. Zero norm gives zero immediately. Otherwise
$$\frac{|f_N(s)|}{f_N(0)}\le
  \left(\frac{|f_N(2^ks)|}{f_N(0)}\right)^{2^{-k}}.$$
First send $k$ to infinity at fixed $N$ so even an enormous finite prefactor disappears. Pass to the limit at $0,s$ only. Density and the spectral theorem finish.

CHECKED extension. A single available depth $k_N$ suffices if the same inequalities hold up to that depth, the terminal estimate holds there and $2^{-k_N}\log^+(K_{N,a}/f_N(0))\to0$ for every nonzero limiting vector. This follows by substitution. The paper takes infinite time first.

**CHECKED finite two-time version, derived here.** For one nonzero word write $f_i=F(2^i s)/F(0)$, where $F$ is its centered reflected correlation. Suppose the reflection interval allows $f_i^2\le f_{i+1}$ for $0\le i\le k$. Fix $0<q<1$ and $g_i=q^{2^i}$. A sufficient condition is
$$
f_{k+1}\le b f_k+e,\qquad 0\le b\le g_k,\qquad 0\le e\le g_k(g_k-b).
$$
Then $f_i\le g_i$ at every earlier index through $k$. Indeed if $f_k>g_k$ then
$(f_k-g_k)(f_k+g_k-b)>0$, contradicting $f_k^2-b f_k\le e\le g_k^2-b g_k$. Descend by squaring. The error budget is sharp for this scalar inference. If increased, a geometric sequence with $f_k$ just above $g_k$ and every Schwarz step an equality passes. The test uses no division by $F(2^k s)$, which could vanish. The [Lean proof](../work/2026-12-23/b01/Window.lean) checks the algebra in a linearly ordered commutative ring for arbitrary depth. It assumes the Schwarz and terminal inequalities.

CHECKED. If $k\to\infty$ and all fixed-index correlations converge to those of the same phase, the hypotheses can be tested on individual generators with dense **span** in the vacuum complement. For each generator and every fixed $i$ the limit obeys $F(2^is)\le q^{2^i}F(0)$. For $m=-\log(q)/s$ its spectral mass on $[0,m-\delta]$ is at most $e^{-\delta 2^i s}F(0)$ for each $0<\delta<m$. Let $i$ grow. The corresponding bounded spectral projection vanishes on a total set, hence everywhere on the complement. A single fixed-index bound on separate generators would not justify this step.

## Limits

A rate in lattice units must be converted to physical time. Finite periodic data do not permit unrestricted doubling. Word-wise positive rates tending to zero give no common gap. This proves neither nontriviality nor convergence. I did not replay the paper's Lean development or audit the multiscale counterterms.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Open, worth trying on the full-field route S1f. Let the outer period grow so $2^ks$ stays inside its reflection interval. Ask for long-time bounds for each fixed centered gauge-invariant word on the same family and phase. Test the log loss divided by the available time, with mesh limits first if the construction demands that order. A factor $a^{-p}$ at fixed outer period fails this test unless removed before that limit. Try a sector with a soft photon as a negative control. The argument cannot produce a rate. The two-time version asks for a relative bound plus a quantified residual in the same state. A common amplitude cancels in an exact ratio. Two unrelated upper bounds do not imply such a ratio.
- Constructive four-dimensional Yang–Mills (2026-12-26) · ARGUED. Even a successful scalar test leaves density in the full space to prove.
