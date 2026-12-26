---
name: One quadrature tolerance for every scaled derivative
does: Uses positive weights to make one complex-disk estimate cover infinitely many derivative orders.
use_when: Fourier or Laplace integral columns feed both interpolation matrices and Taylor sign tests.
kind: computation-to-proof
field: Validated numerics
status: proved
checked: CHECKED by Codex · weight positivity, exactness, error factors and integer budget.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Universal-optimality-of-the-triangular-lattice-September-23-2026/paper.pdf §3, positive quadrature and quadrature error for scaled moments | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-sharp-Fourier-certificate-for-planar-circle-packing-September-23-2026/paper.pdf Appendix A, moment error
found: 2026-12-22
---

## Statement

**PROVED** for the paper's direct and transformed columns. **CHECKED** in this portable form. Split a real integration domain into finitely many intervals of total length $L$. Suppose $A,z$ are analytic on a neighborhood of each closed disk centered on a piece with radius twice its half-length, allowing different continuations on neighboring pieces. For all allowed real $m,y$ suppose on every disk
$$|A(t)\exp(mz(t))|\exp(|yz(t)|)\le M.$$
For each integer $a\ge0$ integrate $A(t)e^{m z(t)}(y z(t))^a/a!$. The same even $N\ge2$ point rule per interval has absolute error at most $4LM2^{-N}$ for every $a$. Atoms are handled separately and exactly.

**CITED** for the rule, **PROVED** for its normalization. Use Fejér's first rule for the interval average at rescaled nodes $\cos\theta_v$, $\theta_v=\pi(v+1/2)/N$, $0\le v<N$, with weights
$$o_v=\frac1N\left(1-2\sum_{j=1}^{N/2-1}\frac{\cos(2j\theta_v)}{4j^2-1}\right).$$
Multiply the average by the length of the interval.

## Why it works

**CHECKED.** The dropped cosine sum costs at most $1-1/(N-1)$ by telescoping, so $o_v\ge 1/(N(N-1))$. Discrete cosine orthogonality gives moments of $\cos(l\theta)$ equal to $0$ for odd $l$, $1/(1-l^2)$ for even $l$, through $N-1$. These are the uniform average moments of the Chebyshev basis. Since $u^a/a!\le e^u$ for $u\ge0$, Cauchy's estimate leaves a degree-$(N-1)$ Taylor tail at most $2M2^{-N}$. Both the integral average and the positive rule have norm one, hence the factor four. The universal-optimality paper uses $L=1,M=10^{83},N=384$, where $4\cdot10^{114}<2^{384}$ yields error below $10^{-31}$.

## Limits

**ARGUED.** Bound the full complex phase on each disk, including the node-dependent density. A pole in a disk or a growing range of $m$ can invalidate the budget. This certifies the rule given the envelope, leaving interval rounding, data binding and the actual matrix tests separate.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, untested. Could certify local character integrals only if disk envelopes survive large coupling and spin. Check the nearest complex singularity and growth of the unnormalized weight first. No global contraction follows.
- ARGUED (2026-12-22) · Untested. Sharp Fourier sign bounds in other dimensions when many derivatives are needed from the same transform.
