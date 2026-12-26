---
name: Lipschitz heat sandwich by exterior powers
does: Dominate all positive trace powers of a weighted heat operator by one heat trace with a local potential penalty.
use_when: A short marked time slab must be raised to a large or noninteger power without charging the sup norm at every site.
kind: bound
field: Statistical mechanics of Bose gases
status: proved
checked: Codex checked the form derivative, exterior-power ordering and the exponential integral. Many-body field bounds not verified.
source: OpenAI math, [§6, colored operator and trace bound](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-density-uniform-condensate-bound-for-dilute-Bose-gases-September-27-2026/build/sections/atypical.tex#L136-L353), [§5, hard-core extension](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Bose-Einstein-condensation-at-positive-temperature-in-the-dilute-hard-sphere-gas-October-5-2026/build/sections/slab.tex#L500-L672)
found: 2026-12-22
---

## Statement

**PROVED · Common finite-color case.** Let $\mathbb H$ be a lower bounded self-adjoint Schrödinger operator with finite positive-time heat traces, given by closed forms on a finite sum of configuration domains with periodic or Dirichlet boundaries. In each component its kinetic energy is $\sum_i c_i\|\nabla_i f\|^2,\ 0<c_i\le c_*$, plus a real multiplication potential. A permutation-symmetric restriction is allowed if the operators and multipliers preserve it. Let $A=\sum_{i=1}^N a(x_i)$ for a bounded real Lipschitz function, with $e^{sA}$ preserving the form domain for $|s|\le1$. For every $\delta>0,\ q>0$,
$$
 X=e^A e^{-\delta\mathbb H}e^A,\qquad
 H'=\mathbb H-\sum_i(2a(x_i)/\delta+c_*|\nabla a(x_i)|^2),\qquad
 \operatorname{Tr}X^q\le\operatorname{Tr}e^{-q\delta H'}.
$$
The stronger conclusion is $\sum_{i\le k}\log x_i\le-\delta\sum_{i\le k}E_i'$ for decreasing eigenvalues of $X$ and increasing energies of $H'$, with multiplicities.

## Why it works

**CHECKED.** Set $u=2s/\delta-1,\ U(s)=e^{uA}e^{-s\mathbb H}e^A$, so $U(0)=I$. For $y=U(s)x$, the real part of the kinetic pairing of $e^{uA}y,e^{-uA}y$ loses only $u^2|\nabla a|^2|y|^2$ per gradient. Thus $\tfrac12\partial_s\|y\|^2\le-\mathfrak q_{H'}[y]$. Integrate from positive time and use strong continuity. Apply the same inequality to alternating tensors of $k$ **whole systems**. Their lowest sum energy is $\sum_{i\le k}E_i'$, giving the product comparison. Subtract $kh$ and maximize over $k\ge0$. Integrate the resulting positive-part comparison using $e^{qu}=\int q^2e^{qh}(u-h)_+\,dh$.

## Limits

**CHECKED.** No operator order between $X$ and the comparison heat kernel follows. The form calculation does not require a Lipschitz multiplier to preserve the operator domain. A sharp spatial cutoff can have infinite gradient cost. The library's collar determinant bounds compositions by exterior norms. This estimate instead produces a specific comparison Hamiltonian and every trace power.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open for a heat-kernel step.** A Lie-group Laplacian has the same product rule. Try the test on a smoothly weighted cut before estimating rare rough fields. First compute the gradient cost in physical units and check the exact Wilson convolution eigenvalues. An unproved identification of Wilson transfer with one diffusion, or an extensive uncompensated potential loss, kills the transfer.
- **ARGUED · Interacting Bose critical temperature (2026-12-22), untested.** Check whether a slab shorter than the inverse temperature still supplies a small attractive field near criticality.
