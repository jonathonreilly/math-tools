---
name: Transporting a primary operation by a truncated extended cube
does: Triple a reduced-power index and keep the extra attaching obstruction in a single Moore quotient.
use_when: The full symmetric cube creates many unwanted cells but the test needs only a two-dimensional Euler pairing.
kind: construction
field: Stable homotopy theory
status: proved
checked: Codex checked the inversion signs, cell degrees, quotient degree and Cartan count. The stable Thom identifications are taken from the paper.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Kervaire-Invariant-Problem-at-the-Prime-Three-September-24-2026/paper.pdf §6.3, lens skeleton, attachment and primary detection, with §§6.1–6.2 for the input
found: 2026-12-22
---

## Statement

**PROVED** at three. Work with 3-local spectra, \(M=S/3\), bottom inclusion \(i:S\to M\), quotient \(q:M\to\Sigma S\). Let \(a:S^{107}\to M,\ qa=\Sigma x\), have nonzero \(\mathcal P^{27}\) between degrees 0 and 108 of its mapping cone over \(\mathbb F_3\). Then there is a triangle
\[
 \Sigma^3 M\to M\xrightarrow{j}T\xrightarrow{\pi}\Sigma^4 M
\]
and \(F:\Sigma^{322}M\to T\) with \(\pi F=x^3 1_M\) (suspensions understood), \(j\) an isomorphism on bottom homology, and \(\mathcal P^{81}:H^0(C_F)\to H^{324}(C_F)\) nonzero. No vanishing of \(x^3\) is required.

## Why it works

**PROVED.** Use the two-skeleton \(L=S^1\cup_3 D^2\) of a lens model of \(BC_3\). Inversion acts by conjugation on its cover \(\widetilde L\). With \(\Sigma_3=C_3\rtimes C_2\), use the principal bundle \(\widetilde L\times EC_2\to L_{hC_2}\) to form \(D^\circ X=(\widetilde L\times EC_2)_+\wedge_{\Sigma_3}X^{\wedge3}\). At three taking \(C_2\)-invariants is exact. Inversion removes both positive cohomology degrees with constant coefficients, but twisting by sign preserves the lens generator. The faithful plane \(\lambda\) in the permutation representation \(\rho=1+\lambda\) has Euler pairing a unit on this twisted two-cell by the Bockstein of the fundamental character.

**CHECKED** degree accounting. The Thom shift by \(\rho\) adds three to twisted homology in degree one. Thus \(D^\circ S^1\simeq\Sigma^4M\) by lowest Hurewicz and homology equivalence. The oriented difference \(106\rho\) is stably spherically trivial at three by the two-dimensional obstruction calculation of §6.3. It adds 318. Constant sections are determined at one point because the augmented base is a 3-local stable equivalence. Hence \(D^\circ(qa)\) represents the ordinary cube in the quotient.

**PROVED** attachment. Filter the full extended cube of \(M\) by number of upper cells. The lower layers are \(\Sigma^\infty B\Sigma_{3+}\), one degree-one cell with boundary 3, and a zero layer since swapping two odd upper cells is sign. Coinvariants identify the three choices of one upper cell and preserve its single boundary. Project these lower layers to \(M\) by augmentation. Pull back the top quotient along \(D^\circ S^1\to D_3 S^1\), then push out the fibre by that projection. This produces \(T\). Compose \(D^\circ a\) into it.

**CHECKED** primary test given the diagonal cone map of §6.3 (Toda's construction is **CITED**). One cone parameter in three factors has normal plane \(\lambda\), so the top generator maps by the Euler pairing to a nonzero multiple of \(u^{\otimes3}\), \(u\) the degree-108 cone generator. No other tensor from degrees \(0,1,108\), even with base degree at most two, reaches 324. Each factor must lose 108 to reach zero. The unique Cartan term is \((\mathcal P_*^{27}u)^{\otimes3}\). The comparisons preserve both tested degrees.

## Limits

The output lands in \(T\). To get an actual class killed by three still requires [correcting the quotient](filtered-correction.md). The argument uses both a vanishing untwisted base and nonzero twisted Euler pairing. Extending the construction to higher powers needs new obstruction data.

## Tried on

- **ARGUED — Yang–Mills (2026-12-22), no use identified.** Tensor cubing a trace also cubes the vacuum and all multiplicities. There is no identified primary operation that isolates the excited contribution.
- **PROVED — strong prime-three Kervaire problem (2026-12-22), worked in §6.** The order-three class in stem 106 supplies \(a\) by the **CITED** criterion of Selick. A proposed iteration first has to remove the new quotient obstruction.
