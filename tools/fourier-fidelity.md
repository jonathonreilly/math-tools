---
name: Fidelity exclusion from a band of Fisher witnesses
does: Convert an excess in averaged quantum Fisher information into a lower bound on infidelity to every small-block mixture.
use_when: Many Fourier tests act on the same state and separate operator norm bounds lose the band size.
kind: bound
field: Quantum information
status: proved
checked: Reader checked the block estimate, purification centering and a vector Parseval proof. Fermionic factorization and experimental extraction not audited.
source: https://arxiv.org/pdf/2612.40099v1 Supplement, Theorems S2–S3, equations (S34)–(S65), PDF pp. 12–16
found: 2026-12-26
---

## Statement

PROVED, finite tensor-product case. Take N sites with a complete set of N Fourier characters with orthogonal columns of squared norm N. Let O_r be site-local Hermitian operators of spectral width ≤Δ with Δ>0. Write \(C_q,S_q=\sum_r(\cos(qr),\sin(qr))O_r\) componentwise. For a density matrix ρ and a nonempty set K of distinct modes put
\[
 f=\frac{\sum_{q\in K}(F_Q(\rho,C_q)+F_Q(\rho,S_q))}{N|K|}.
\]
Here \(F_Q(\rho,A)=2\sum_{i,j:p_i+p_j>0}(p_i-p_j)^2|A_{ij}|^2/(p_i+p_j)\) in a spectral basis with weights p. If σ is a mixture of pure states factoring over blocks of at most k sites (partitions may vary) and \(F=\|\sqrt\rho\sqrt\sigma\|_1^2\), then for \(f\ge k\Delta^2\),
\[
 1-F\ \ge\ \frac{|K|}{4N}\left(\sqrt f/\Delta-\sqrt{Fk}\right)^2
 \ \ge\ \frac{|K|}{4N}\left(\sqrt f/\Delta-\sqrt k\right)^2 .
\]

## Why it works

CITED. Uhlmann gives purifications Φ of σ labelled by its ensemble and Ψ of ρ with overlap √F on a sufficiently large ancilla. Quantum Fisher information is bounded by four times purification variance with an arbitrary ancillary generator. CHECKED. Subtract each component's conditional mean diagonally on that label. On Φ, variances add over blocks. In each block B the squared widths of the two quadratures sum to at most Δ²|B|² by the triangle inequality for (|cos|,|sin|), giving total variance ≤NkΔ²/4 per mode. Write Ψ=√F Φ+√(1−F)χ. On unit χ form vectors \(v_r=(O_r\otimes I-I\otimes\mathrm{diag}\langle O_r\rangle_j)\chi\), extending unused labels by any value in the spectral interval. Their norms are ≤Δ. Summing squared cosine and sine combinations over all modes gives \(N\sum_r\|v_r\|^2\le N^2\Delta^2\) by orthogonality. Restrict to K, apply the triangle inequality in the direct sum and rearrange.

## Limits

F is squared fidelity. A fixed number of modes loses 1/N. The conclusion excludes small-block approximants and says nothing by itself about the energy spectrum.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, untested as a way to falsify a block-product reference for a normalized transfer power. Test a fixed physical momentum window as the mesh shrinks. If |K|/N vanishes without compensating Fisher growth this cannot give a fixed error. Even a pure vacuum can be entangled.
