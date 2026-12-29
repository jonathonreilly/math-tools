---
name: Iterated localization preserving a traced class
does: Keep the support cost polynomial only once while repeatedly shrinking the norm of a representative with fixed nonzero pairing.
use_when: A global primitive is cheap in a deep region and cutoff errors admit cellwise integral bounds outside it.
kind: multiscale
field: L² Dolbeault theory on coverings
status: proved
checked: CHECKED by Codex for the overlap and volume factors, the exponent and the fixed-pairing contradiction.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-abelianity-conjecture-for-special-compact-Kahler-manifolds-September-23-2026/build/sections/spectral.tex#L9-L26 (§3, zero spectrum) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-abelianity-conjecture-for-special-compact-Kahler-manifolds-September-23-2026/build/sections/spectral.tex#L498-L532 (§3, smoothing) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-abelianity-conjecture-for-special-compact-Kahler-manifolds-September-23-2026/build/sections/spectral.tex#L611-L857 (§3, iteration and compact diagonal)
found: 2026-12-26
---

## Statement

**PROVED (one step isolated).** Work on a differential complex of forms with \(d=\bar\partial\), with pointwise metric indexed by \(S\ge1\), measure \(dV_S=S^n dV_1\), and a linear pairing \(\Lambda\) of compactly supported closed currents vanishing on compactly supported exact ones. Cells cover the space with multiplicity at most \(M\). Let \(F\) be smooth, compactly supported, closed and supported in a prescribed region. Assume

- \(dv=F\) with \(\|v\|_{S,k}^2=\int |v|_S^2 k\,dV_S\le a^2\|F\|_S^2\), \(k>0\).
- A compactly supported smooth \(\chi=1\) near that region has wedge norm \(\|d\chi\wedge\|_S\le L\). On each cell meeting \(\operatorname{supp}d\chi\), \(\int_C k^{-1}dV_1\le H\).
- A smoothing chain map \(K\) preserves \(\Lambda\) on closed compact currents, has propagation \(\le R\) in the fixed metric and satisfies
\[
 \|KB\|_S\le C S^{n/2}\left(\sum_C(\int_C|B|_S\,dV_1)^2\right)^{1/2}.
\]

Then \(F'=K(F-d(\chi v))\) has the same pairing, is smooth and closed, is supported within \(R\) of \(\operatorname{supp}d\chi\), and satisfies
\(\|F'\|_S\le CL\sqrt{MH}\,a\|F\|_S\).

## Why it works

**CHECKED.** The remainder is \(-d\chi\wedge v\). Cellwise Cauchy–Schwarz costs \(H\), and summing squares costs \(M S^{-n}\) against the weighted norm. The smoothing factor cancels the volume conversion. Only \(\chi v\) has to be pushed down. If successive output neighbourhoods lie in the next input regions, norms multiply but only the last support volume enters the final pairing.

**PROVED.** For a connected infinite normal cover \(U\to M\) of a connected compact Kähler orbifold of complex dimension \(n\), the paper assumes gaps in every scalar \((p,0)\) degree for contradiction. On the diagonal deck quotient of \(U\times U\), take \(E=p_y^*K_M\), metric \(\omega_x+S\omega_y\), \(S=N^2\). Smoothed projection of the lifted diagonal to holomorphic degree entirely in \(y\) pairs to \(\int_M\omega^n\) after trace. A clipped negative potential makes \(k=1/N\) on the input. The [weighted inverse](weighted-lift.md) with \(t\lesssim N^{-1/2}\log N\) gives \(a=O(N^{-1/6})\). Depths \(N^{3/4-2(j-1)\zeta}\), marking one factor \(N^{-\zeta}\) lower, leave room for propagation for fixed \(r>30n+6,\ 0<\zeta<1/(8r)\). The smoother is an even wave multiplier with compactly supported Fourier transform and value one at spectral zero.

## Limits

**CHECKED.** With uniform step constants in \(N\), final volume \(O_r(N^{2n})\), endpoint metric cost \(N^n\) and a bounded test density, the pairing is \(O_r(N^{2n-r/6})\). This contradicts fixed positive pairing, forcing zero into at least one spectrum. No eigenvector follows. **CITED.** The proof uses exponential integrability for plurisubharmonic functions. I have not verified that input, the Monge–Ampère continuity argument or the global kernel estimates.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** As a diagnostic for a claimed gap, seek a protected nonvacuum pairing with this kind of localization. Check first whether projection off the vacuum annihilates the pairing. No such class identified. The argument would obstruct a gap.
- **ARGUED · Zero-in-the-spectrum problem (2026-12-26).** Beyond Kähler covers, test for a depth function with an inverse-weight integral bound on cutoff cells. Without it the support count alone gives no gain. Open as a transfer.
