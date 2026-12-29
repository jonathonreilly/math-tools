---
name: Gap collapse by rational labels
does: Use a sparse set of approximate energies to force small consecutive gaps and many close pairs.
use_when: A shared denominator costs fewer labels than states after unfolding.
kind: counterexample
field: Spectral statistics
status: proved
checked: Codex checked the component count, pair estimate, boundary correction and exponents by hand.
source: https://hexagonmath.org/2612.07522v1 §2, Theorem 2.1 and Remark 2.2, pp. 5–8 and (3.7)–(3.8)
found: 2026-12-27
---

## Statement

**PROVED** Let d > 2, a_i > 0, and take all positive integer m in d dimensions, optionally in a fixed residue class modulo a fixed k. Order Q_a(m) = Σ a_i m_i² with multiplicity. Unfold by F(E) = c E^{d/2}, where c is the volume of the positive orthant of Q_a ≤ 1 divided by k^d (k = 1 without restriction). Along R → ∞ take positive rational b with Db integral, D a positive integer, ε = ‖a−b‖∞, D/R^{d−2} → 0 and εR^d → 0. Up to T = cR^d all but O(DR²) consecutive unfolded gaps are ≤ CεR^d. For fixed s > 0 the ordered count of different indices at distance ≤ s divided by T is ≥ c₁R^{d−2}/D−c₂. A uniform origin on [0,T] sees a point within s with probability O((s+εR^d)D/R^{d−2}). Constants may depend on a, d and the class.

## Why it works

**CHECKED** There are N ∼ T states by rescaling the ellipsoid. Each label DQ_b is an integer of size O(DR²). Its raw spread is O(εR²), amplified by at most O(R^{d−2}) under F. Split at gaps wider than this diameter. No label crosses a cut, so M labels give at most M−1 cuts. Occupancies give Σ n_i(n_i−1) ≥ N²/M−N. For origins include points through T+s before covering each label by its s-enlarged interval.

**PROVED** The box uses (1,ξ,ξ²) and approximants r of denominator q with |ξ−r| ≤ 2q⁻⁸. **CHECKED** At D = q² and R = q^{5/2} both errors are O(q^{−1/2}).

## Limits

**CHECKED** A weak limit of gap laws need not preserve the mean. The result concerns high levels along a subsequence. I did not audit the global Diophantine lower bound for the example.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, failed as a gap criterion. Shift every excited energy by a common amount. The internal spacings persist while the vacuum separation changes.
- Berry–Tabor spectral statistics (2026-12-27) — ARGUED, a test of proposed arithmetic hypotheses for individual integrable systems. It does not address a generic parameter law.
