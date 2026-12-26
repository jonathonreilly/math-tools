---
name: Matching a temperature secant before a marginal exit
does: Calibrate a nonlinear exit time by taking the second derivative in a shorter renormalization run.
use_when: One run reaches the physical stop and another has an analyticity disk wide enough for Taylor control.
kind: multiscale
field: Berezinskii–Kosterlitz–Thouless transition
status: proved
checked: CHECKED the scale inequalities, linear growth, invariant, outgoing cone and time constant. I did not verify all activity estimates or the differentiable comparison of readouts.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Essential-Singularity-of-the-Correlation-Length-in-the-Planar-XY-Model-October-5-2026/paper.pdf §§3.2–3.5, 4.1–4.4, 6.4 | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-critical-logarithmic-correction-for-the-planar-XY-model-October-5-2026/paper.pdf §5, physical comparison of different entries
found: 2026-12-22
---

## Statement

**PROVED.** In the nearest-neighbor square XY ferromagnet with interaction \(b\cos(\theta_x-\theta_y)\) and uniform angular probability, define \(m(b)\) by the infinite-volume free-boundary axis two-point exponential rate, \(b_c=\inf\{b>0:m(b)=0\}\). For scale factor \(L\) in the paper's fixed small-activity scheme, its normalized gradient and first harmonic coordinates \(W_j=(x_j,y_j)\) have critical derivative \(j^{-1}\partial_b W_j\to P(1,-1/2)\), \(0<P<\infty\), on the interior ranges \(2^{k-1}\le j\le5\cdot2^{k-1}\) of runs of entry side comparable with \(2^k\). With \(\epsilon=b_c-b\), \(\delta=\sqrt\epsilon\), the first outgoing crossing of \(x=-d\) for sufficiently small fixed \(d>0\) has \(\delta j_e\to T=\pi/\sqrt{3P}\). The separate [profile comparison](moving-profile.md) and mass bounds give \(\delta\log(1/m(b))\to T\log L\).

**CHECKED · Portable matching step.** Put \(s\asymp\epsilon^{-1/3},\ J=\lfloor C_*\log s\rfloor\). Suppose the short run at entry side comparable with \(J\) has a uniformly bounded analytic \(W_J\) on radius \(\rho=cJ^{-2}e^{-2\gamma J}\), with \(4\gamma C_*<3\). Let \(V\) be its critical derivative of order \(O(J)\) and \(S\) the long-run secant (divide by \(-\epsilon\)). Require a shared physical readout comparison
\[
 \|D_J(S-V)\|\le C(\|S\|+\|V\|)/J+o(1)+O(\epsilon\rho^{-2}),
 \qquad \sup_J\|D_J^{-1}\|<\infty .
\]
Then \(S=V+O(1)\). Indeed Cauchy's remainder is \(O(J^4 e^{(4\gamma-3/C_*)J})=o(1)\). Absorb the term containing \(S\), get \(S=O(J)\), and substitute back. Meanwhile \(\epsilon s^2\to0,\ \delta^{-1}=o(s^2)\), allowing the long run to reach exit.

## Why it works

**PROVED.** Stable remainders contract until their secants cost \(O(\|S\|/J)+e^{-cJ}\). Two torus readouts see the two scalar directions. The critical linearization has matrix \(I+M/j\) to summable error, \(M=\left(\begin{smallmatrix}0&-2\\-1&-1\end{smallmatrix}\right)\). The [strict finite response](poisson-response.md) prevents the physical derivative from decaying entirely into the stable mode. **CITED** critical activity estimates enter here.

**CHECKED.** The growing eigenvector is \(q=(1,-1/2)\) with multiplier \(1+1/j\), telescoping to \(i/J\). For \(J\le i\le\eta/\delta\), a perturbation error per step \(O(\epsilon(1+\log j)/j+\epsilon^2j^2)\) therefore costs \(O(\log J/J+\eta^2)\) after division by \(\epsilon i\). For \(w=\delta j\), scale \(W_j\) by \(1/\delta\). Its limiting flow
\[
 X'=-Y^2,\quad Y'=-XY,\qquad
 (X,Y)=(1,1)/w-wPq+O(w^3)
\]
has \(X^2-Y^2=-3P\), hence \((X,Y)=k(\cot kw,\csc kw)\) for \(k=\sqrt{3P}\). Convergence on compact intervals before the pole alone does not locate exit. On the outgoing branch start at \(Y=B\gg1\). The ratio \(r=-x/y\) changes by \(y(1-r^2)+O(y^2+j^{-2}y)\), preserving \([1/2,2]\) at small \(y\) with remainders \(O(y^2)\). Growth \(cy^2\le y_+-y\le Cy^2\) then costs at most \(O(1/(B\delta))\) more steps by summing reciprocal differences. Send \(B\) to infinity last.

## Limits

A second derivative on a bare disk of radius \(s^{-2}\) gives error \(O(\epsilon s^4)\), which diverges. Rank loss of the readouts, failure of derivative comparisons or \(P=0\) defeats the calibration. The physical mass needs its own argument beyond the small-activity regime.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** Match a coupling secant through common finite-volume observables before leaving weak coupling. First compute the rank after quotienting redundant gauge directions and the radius needed for the *short* run. The two-dimensional normal form and its square-root law have no automatic four-dimensional interpretation.
