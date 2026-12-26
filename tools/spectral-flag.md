---
name: Paired spectral bound across a raising insertion
does: Discard forbidden pairs of generalized eigenspaces before taking norms of long transfer products.
use_when: A conserved or monotone label must jump at a defect while the cheapest labels on the two sides are incompatible.
kind: decay-and-gaps
field: Spectral theory of lattice transfers
status: proved
checked: Codex checked the projection argument, integer minimization and scale cancellation. Lean checked the discrete excess using an excitation indicator. The trace spectra and their realizations are paper inputs.
source: 237.01 spectra from exact traces https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Radial-transfer-estimates-and-polygon-length-laws-for-honeycomb-walks-September-26-2026/build/sections/plateau.tex#L99-L116 · 237.01 central interval and nonvanishing https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Radial-transfer-estimates-and-polygon-length-laws-for-honeycomb-walks-September-26-2026/build/sections/plateau.tex#L159-L216 · 237.01 paired rate and larger scale cancellation https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Radial-transfer-estimates-and-polygon-length-laws-for-honeycomb-walks-September-26-2026/build/sections/two-08-hierarchy.tex#L85-L148
found: 2026-12-22
---

## Statement

**PROVED** (finite spectral cut form). Let \(T_L,T_R\) be compact operators on labeled Hilbert spaces with closed decreasing flags \(F_s=\{\text{support on labels}\ge s\}\). At a regular spectral radius cutoff \(r>0\), use the finitely many Riesz projections outside \(r\). Suppose \(\mathrm{ran}\,P_\lambda^L\subset F_{a_\lambda}^L\), \(P_\mu^R F_s^R=0\) for \(s>b_\mu\), and bounded \(C\) sends \(F_s^L\) into \(F_{s+d}^R\). Then \(P_\mu^R C P_\lambda^L=0\) unless \(b_\mu-a_\lambda\ge d\). For \(T_R^m C T_L^m\) each retained surviving pair costs at most
\[
 K_{\mu\lambda}\|C\|(1+m)^{q_\mu+q_\lambda-2}|\mu\lambda|^m
\]
where \(q\) denotes largest Jordan size. The omitted part costs \(O(\|C\|r^m(\|T_L^m\|+\|T_R^m\|+r^m))\). A way to establish the flag hypotheses is to compute power traces on invariant flags and quotients, excluding the eigenvalue on the unwanted side.

## Why it works

**CHECKED** The range passes through the raising map into the kernel of the right projection. Powers commute with their own projections so generalized eigenvectors cannot restore a forbidden pair. Expand each finite Jordan block and bound the two complementary powers by resolvent integration on radius \(r\).

**PROVED** In the one-mark calculation the paired slopes are \(-1/2+8i/9,\ 1/2+8j/9\) with \(j\ge i\). The exponent is
\(5/4+3(j-i)+8(i^2+j^2)/3+6(e_L+e_R)\),
where positive excitations start at \(1/6\). **CHECKED** The minimum needs \(i=j=e_L=e_R=0\). The next cost is at least one higher. The paper uses a positive lower bound with exponent \(19/12<9/4\) to prevent universal cancellation of the first term. In the two-mark calculation the jump \(3/2\) forces \(s_L^2+s_R^2\ge9/8\). Restoring the middle and denominator factors gives \(k^{-9/8}(N/k)^{5/24}N^{-5/24}=k^{-4/3}\).

## Limits

The flag bounds are additional data beyond total power traces. Degenerate eigenvalues need extreme labels over the whole block. The second estimate absorbs \(N^{o(1)}\) only for \(N\le k^{C_0}\) with \(C_0\) fixed. An upper bound cannot by itself certify a leading amplitude.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, failed for a mandatory charge jump in the full trace. The identity insertion preserves the neutral sector including neutral excitations. For a marked line one could first tabulate allowed SU(2) representation pairs and ask if the cheapest retained pair disappears. A singlet insertion already permits every diagonal pair. A charged-sector improvement would still leave the neutral trace.
