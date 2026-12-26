---
name: Cut translations after removing the condensate
does: Estimate a momentum characteristic function by shifted box traces with the boundary cost paid only by the excitation density.
use_when: The total density is large and one has separate bounds on oscillations within cells and on their nonconstant means.
kind: comparison
field: Quantum depletion and momentum distributions
status: proved
checked: Codex checked the multiplier estimate, both trace cross terms and the explicit constant. Infrared occupation estimates were not reproduced.
source: OpenAI math, [§10, translated states and shifted boundaries](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Quantum-Depletion-and-Momentum-Distribution-in-the-Dilute-Hard-Sphere-Bose-Gas-October-5-2026/build/sections/momentum.tex#L12-L108)
found: 2026-12-22
---

## Statement

**PROVED · Operator form.** On the three-torus of side $K$, volume $V$, let $\gamma\ge0$ be trace class on $L^2$. Assume $B/R,K/B$ are positive integers, $K>2(B+H)$ and $0\le |h|\le H$. Let $P_0$ project onto constants and $P_R$ onto functions constant on each fixed $R$-cube. Write $W=1-P_R,\ Q=P_R-P_0,\ a=\operatorname{Tr}(\gamma W)/V,\ b=\operatorname{Tr}(\gamma Q)/V$. Translate by $T_h f(y)=f(y+h)$. For a partition $\mathcal C$ into $B$-cubes shifted by a uniform element of $\{0,R,\dots,B-R\}^3$ put $T_h^\mathcal C=\sum_{C\in\mathcal C}1_C T_h 1_C$. Then
$$
 \frac1V\left|\operatorname{Tr}\gamma\left[(1-P_0)T_h(1-P_0)-\mathbb E_{\mathcal C} WT_h^\mathcal C W\right]\right|
 \le b+2\sqrt{ab}+\frac{3(H+2R)}B a.
$$
The first trace divided by $V$ is the Fourier transform at $h$ of $V^{-1}\sum_{p\ne0}\langle u_p,\gamma u_p\rangle\delta_p$, $u_p=V^{-1/2}e^{ip\cdot y}$, $p\in (2\pi/K)\mathbb Z^3$.

## Why it works

**CHECKED.** Expand $1-P_0=W+Q$. Hilbert–Schmidt Cauchy–Schwarz with $\gamma^{1/2}$ and unitarity bound the two cross terms by $V\sqrt{ab}$ each, the $Q,Q$ term by $Vb$. The averaged cut error sends $f(y)$ to $c(y) f(y+h)$, where $c(y)$ is the fraction of separating partitions. In each coordinate at most $H/R+2$ out of $B/R$ shifts separate the points, also at a periodic seam. Sum over axes and use $\operatorname{Tr}(W\gamma W)=Va$. The same $W$ works for every shift.

## Limits

**CHECKED.** One needs the coarse nonconstant occupation $b$ independently small. The cost of moving a boundary before projection can grow like the whole particle density. A characteristic function at a single displacement does not establish tightness or a limiting density.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), untested.** A projected cut comparison would need a common subspace for all shifted cuts. Test the total trace in omitted low modes, including degeneracies, at two cutoffs. A growing trace or incompatible projections defeat this use. The projection assumes considerable vacuum information.
- **ARGUED · Bose condensation in the critical window (2026-12-22), untested.** Try momentum tests away from zero first. An order-one coarse nonconstant occupation would prevent this direct reduction.
