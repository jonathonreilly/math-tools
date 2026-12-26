---
name: Excluding intermediate limits on a moving scale window
does: Use telescoping logarithmic gains to rule out a plateau without any uniform onset scale.
use_when: A bounded positive diagnostic has a strict liminf gain along moving scales but the initial value may be tiny.
kind: rigidity
field: Near-critical lattice systems
status: proved
checked: CHECKED the finite-window proof, a failure example without the lower bound, and the location of the jump. Gaussian identification of moving limits remains a paper input.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Essential-Singularity-of-the-Correlation-Length-in-the-Planar-XY-Model-October-5-2026/paper.pdf §§5.1, 5.5–5.6, profile and face phase | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-critical-correlation-exponent-of-the-planar-XY-model-September-24-2026/paper.pdf §2.3, fixed-temperature ratio
found: 2026-12-22
---

## Statement

**PROVED · Abstracted from §5.6.** Let \(\delta_k\downarrow0\), \(0<z_{k,j}\le1\) for integer \(j\ge1\), and \(A:(0,\infty)\to[0,a]\) nonincreasing. Suppose the following hold on every compact interval inside \((0,\infty)\).

1. For \(\delta_kj_k\to w>0\), \(-\log z_{k,j_k}=o(j_k)\).
2. For each sufficiently large fixed integer stride \(r\), the ratio \(z_{k,j+r}/z_{k,j}\) is bounded below by \(c_r>0\) throughout that window for large \(k\).
3. At each positive continuity value \(A(w)\), along **every** such sequence of starting indices, the liminf of this ratio is at least \(cL^{r\kappa(a-A(w))}\) with \(c,\kappa>0,\ L>1\) independent of \(r,w\).

Then every continuity value is 0 or \(a\). If a diagnostic tends along every such sequence at each continuity point to \(g A(w)\) with \(g>0\), equals \(ga\) in the limit for \(0<w<T\), and has limsup strictly below \(ga\) on one sequence tending to \(T\), then \(A=a\) before \(T\) and \(A=0\) after \(T\). No value at \(T\) is forced.

## Why it works

**CHECKED.** An interior continuity value gives \([u,v]\) of positive length whose values stay in \([\eta,a-\eta]\). Fix \(r\) making the lower factor exceed 2. Use a single residue class modulo \(r\). On cells of width \(r\delta_k\) lay down \(\log(z_{k,j+r}/z_{k,j})\) and extend by zero outside the selected cells. Almost every point is a continuity point. Fatou with the common lower bound gives integral liminf at least \((v-u)\log2\). The integral telescopes to
\[
 r\delta_k\big(\log z_{k,j_+}-\log z_{k,j_-}\big)\le r\delta_k\,o(j_-)\to0 .
\]
This rules out the interval. A later continuity point with value \(a\) would force constancy across \(T\), contradicting the exit diagnostic.

**PROVED · Obtaining the starting value.** In the planar Bessel application take the [symmetric face coefficient](face-charge.md) at side \(D_0 L^j\), \(a=8\pi,\ \kappa=1/(4\pi)\). At criticality the ratio has an eventual lower bound \(c_1>0\) independent of fixed large \(r\), with onset allowed to depend on \(r\). Iterating on each residue gives \(\liminf j^{-1}\log z_j\ge r^{-1}\log c_1\). Send \(r\to\infty\), then transfer the result to \(b_k\le b_c\) by parameter monotonicity. Keeping just one central charge in the soft joining sum gives the rough bound \(c_r\). The torus cosine variance locates the jump with \(g=1/(8\pi^2)\).

## Limits

**CHECKED.** On an interval ending at \(v\), \(z_{k,j}=\min(1,e^{j-2v/\delta_k})\) gains \(e^r\) per stride while staying below one. It spends an initial deficit of order \(1/\delta_k\). A rough lower ratio alone cannot prevent this. Pointwise convergence on one fixed grid also gives no lower bound at all moving starts.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** Try a positive normalized defect across a moving logarithmic range. First check for a perimeter or area counterterm making the logarithmic starting deficit comparable to the window length. Then check the gain for weak U(1). A common gain cannot select a gap.
