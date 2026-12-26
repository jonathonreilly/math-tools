---
name: Forgetting a fixed core under small mean losses
does: Turn one-sided kernel bounds and independent mean losses into a uniform endpoint density bound.
use_when: Many positive interfaces intervene between an uncontrolled inner weight and a final test.
kind: decay-and-gaps
field: Positive kernels and planar spins
status: proved
checked: CHECKED the forward and backward normalization, contraction and explicit dependence on the lower quantile. The critical-height inputs were not reproduced.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Critical-Spin-Field-of-the-Planar-XY-Model-October-5-2026/paper.pdf §§5.1–5.4, especially §5.3 and (10)–(11)
found: 2026-12-22
---

## Statement

**PROVED.** Let \(m_i\) be probability measures and let \(0<t_i(u,v)\le1\) be measurable on neighboring spaces, with
\[
 \int(1-t_i)\,dm_i\,dm_{i+1}\le\xi<1/64.
\]
For a fixed measurable \(0<g\le1\) almost everywhere, normalize \(g(u_1)\prod_{i<N}t_i(u_i,u_{i+1})\) against the product of the \(m_i\). Its last marginal has density at most 2 relative to \(m_N\) for every sufficiently large \(N\). No uniform lower bound on \(g\) or any row of \(t_i\) is required.

## Why it works

**CHECKED.** Write \(L_if=\int t_i(u,\cdot)f(u)\,dm_i(u)\). Start \(q_1=1\), set \(\beta_i=\int L_iq_i\,dm_{i+1}\), \(q_{i+1}=L_iq_i/\beta_i\). Inductively \(\beta_i\ge1-2\xi\), \(q_{i+1}\le M=(1-2\xi)^{-1}<2\). Reversing any finite chain gives the same density bound.

Propagate \(f_1=g\) with the **same** divisors. Then \(c_i=\int f_i\,dm_i\) is the mean of \(g\) against the normalized backward law. Choose \(d>0\) with \(m_1(g<d)<1/4\). Thus \(c_i\ge d/2\). For \(E_i=f_i-c_iq_i\),
\[
 E_{i+1}=\big[L_iE_i-q_{i+1}\int L_iE_i\,dm_{i+1}\big]/\beta_i .
\]
The constant part of the kernel kills the mean-zero input. The Hilbert–Schmidt norm of \(t_i-1\) is at most \(\sqrt{\xi}\). Thus \(\|E_{i+1}\|_2\le\rho\|E_i\|_2\) with \(\rho=3M\sqrt\xi<1\). For the last step use \(\|L_iE_i\|_\infty\le\|E_i\|_2\). For \(N\ge2\),
\[
 \|f_N/c_N-q_N\|_\infty\le6M\rho^{N-2}\|E_1\|_2/d .
\]
Add \(M\) to get the claimed bound eventually.

**PROVED · Application.** Take relative heights in buffer bands of successive annuli. Keep the exterior as one joint factor. Divide the ratio of joined to cut weights at given band data by its centered value at zero. Precision comparison gives the cap 1. Under independent bands the ratio of shifted to centered means is exactly the quotient of the corresponding sector costs after and before joining. [Fixed holes](fixed-holes.md) control that quotient and widely separated flat pins control the centered mean. This is how a loss estimate under a product measure becomes useful on the actual chain.

## Limits

A changing core needs quantitative control of \(d\) relative to \(\rho^N\). Sparse large positive spikes of an uncapped kernel are invisible to a small mean deficit. The conclusion concerns a normalized endpoint, with no lower bound on the product of all normalizers.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** Try to factor a slab kernel by positive slice weights so that the remaining interface has small independent mean loss. Test the cap and the loss together as the mesh shrinks. A cap growing like the exponential of the face area kills this normalization. For a test that tolerates spikes see the [opposite-slice criterion](../work/openai/b03/wilson.md).
