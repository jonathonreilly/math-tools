---
name: Two orthogonal fields for one spectral count
does: Use a second orthogonality relation to sharpen a trace bound for a low-frequency subspace.
use_when: Modes and their differentiated partners are both orthonormal and the score emphasizes low frequencies.
kind: bound
field: Periodic Maxwell equations
status: proved
checked: CHECKED the two Bessel estimates and the optimizing integral by hand.
source: https://doi.org/10.5281/zenodo.25651741 main paper pp. 3–5, equations (4) and (12), Theorem 1
found: 2026-12-26
---

## Statement

PROVED. Let \(0<m\le1,\ \Omega>0\). In the three-dimensional Bloch decomposition use \(p=k+G\), reciprocal vectors \(G\) and one fundamental zone for \(k\). Ignore \(p=0\) on a null set. For each \(k\), suppose modes \(0<\omega_j<\Omega\) have orthonormal transverse vector fields \(H_j\) in Fourier coordinates. Their number is at most twice the number of \(|p|<\Omega\). Suppose each transverse coefficient along an orthonormal frame has form \((\omega_j/|p|)\langle f_{p,a},E_j\rangle\) with the \(E_j\) orthonormal and \(\|f_{p,a}\|^2\le m\). For measurable data, writing \(s=\sqrt m\),
\[
 \frac1{8\pi\Omega}\int_{\rm zone}\sum_{j,p}|H_{j,p}|^2/|p|^2\,dk
 \le s\,\frac{2+s^3}{1+2s^3}.
\]
For periodic scalar relative permittivity \(1/E\le\rho\le1\), \(m=\langle\rho\rangle\), the partner is the electric field weighted by \(\sqrt\rho\). Min–max supplies the count.

## Why it works

CHECKED. Bessel on the two families caps the unfolded occupation at \(2\min(1,m\Omega^2/|p|^2)\). Total occupation is at most twice the ball volume. Fill this cap from zero to radius \(R\Omega\), \(R=(1+2s^3)/(3s^2)\). Subtract the constant price \((R\Omega)^{-2}\) to verify optimality. The integral reduces to \(s+s^2(1/s-1/R)\).

## Limits

Turning this into a channel estimate also needs the source's one-mode velocity bound, with a contrast-dependent factor, and coarea. Neither the sharp numerical range nor the full Maxwell analysis was reverified. Dimension three makes the price locally integrable.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, untested. Try to control the multiplicity of excited transfer modes using an orthogonal derivative family. Kill the approach if only a volume-sized state count or a derivative norm diverging in lattice units is available. A second orthogonality law alone also works in free theories.
- Yang-Mills mass gap (2026-12-29), row 2755, gpt-6.3-astra max, four sessions, author only, not checked. Worked out on the Wilson field, 3 trials. (1) Pair low scalar modes with their gradients divided by the square root of their positive eigenvalues. For a unit test on link components, Bessel bounds the sum of squared overlaps by one. Outcome: FAILED as a count. Summing over a test space costs its dimension and the same estimate holds for transverse photons. Keep the gradient normalization. (2) Use both signs of the actual same-direction hopping matrix at diagonal scale six. Prove coercivity on boxes with a density of good trees, then cover the powers by finite propagation and (4). Outcome: PROVED stretched exponential (10) through diffusive orders on slow gradients. This calculation freezes the field and uses the flat diagonal. (3) Differentiate the already summed corner force on the opposite link and test by a smoothed adjoint derivative. Bound both ends of the exact intervening diagonal spectrum, (37)–(44). Outcome: PROVED a positive reading inside a pair of actual turns through each qualifying direction on low directional energy inputs with controlled nearby deficits. Using a bare derivative without paying for the input derivative loses the second term of (43). Numbers in brackets are equations of the [write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-toolkit-new.md).
