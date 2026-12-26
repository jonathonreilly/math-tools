---
name: Bounding valuation orbits by labelled strata
does: A bounded marked resolution bounds the arithmetic orbits of all low-discrepancy valuations at once.
use_when: Weights of valuations are unbounded but the ambient varieties and the marking degrees are controlled.
kind: counting
field: Arithmetic birational geometry
status: proved
checked: CHECKED by Codex for determinant cancellation, equal-weight blowups and the orbit bound
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Arithmetic-Stein-degree-bounds-for-log-Calabi-Yau-pairs-September-25-2026/build/paper.tex#L334-L376 (weights lemma) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Arithmetic-Stein-degree-bounds-for-log-Calabi-Yau-pairs-September-25-2026/build/paper.tex#L401-L578 (embedded resolutions and Fano orbits)
found: 2026-12-26
---

## Statement

**PROVED.** Over a characteristic zero field \(k\), fix \(q,n\ge1,\ \epsilon>0\). Let \(Q\) be a normal geometrically integral projective \(\epsilon\)-lc Fano \(q\)-fold, \((Q,\Lambda)\) log canonical with \(\Lambda\ge0,\ n(K_Q+\Lambda)\sim0\) as an integral principal divisor. For every divisorial valuation over \(k\) with log discrepancy \(<1\), the algebraic constants in its residue field have uniformly bounded degree over \(k\), depending only on \(q,\epsilon,n\).

More precisely if over a finite extension \(F/k\) one has a smooth log resolution with a reduced simple normal crossing divisor containing the crepant boundary support and at most \(M\) geometric components and intersection strata in total, the bound is \([F:k]M!\).

## Why it works

**PROVED.** For the full reduced crossing divisor the discrepancy is integral, nonnegative and below one, hence zero. The centre must be an intersection stratum, since adding another transverse hypersurface through a smaller centre would make the discrepancy negative. Blow up the intersection of two marked branches with values \(u,v>0\). The exceptional value is \(\min(u,v)\), subtracted from both old values. The positive sum decreases. Unequal values select a section of the exceptional projective line, equal values select its generic point over the centre. A divisor is eventually reached. Thus fixing the finite labels fixes every valuation because the integer values on fixed branches are unchanged. Geometric conjugates correspond to embeddings of the residue constants.

**PROVED using CITED boundedness of Fano varieties (BAB).** A bounded geometric very ample \(L\) has \(r=h^0(L)\le L^q+q\). Numerical triviality implies triviality by vanishing and Riemann–Roch. Resolution Betti bounds therefore control the Picard lattice rank. The finite Galois action on it injects modulo 3, giving a bounded extension fixing the class. Descend \(L^{\otimes r}\otimes(\det H^0(L))^{-1}\) to obtain a polarization \(A\). The marked degree is at most \(n((q-1)A^q+2)\) by slicing to a curve. Bounded embedded resolution now supplies \(M\).

## Limits

**CHECKED.** If a choice of lifts multiplies a composition by \(c\), both the tensor power and determinant acquire \(c^r\), so the corrected bundle has an actual descent datum. Fixing only the class would not suffice. At equal weights a proper new centre away from the two marked sections would contradict discrepancy zero. At discrepancy one, ordinary points off the marking on \(\mathbb P^1_{\mathbb Q}\) already have unbounded degrees (mark 0 and infinity). I did not verify BAB or the resolution bounds independently.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No use seen. Fixing discrete labels does not fix a continuous family of gauge fields or control its mass.
- **PROVED · Birkar's Stein-degree problem over a point (2026-12-26).** Works even when the specified component has been contracted and survives only as a valuation.
