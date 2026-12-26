---
name: Separating two spectral tails by high-order coefficients
does: Isolate two positive channel sums from mixed moments whose cross weights vanish uniformly.
use_when: A nearby pole fixes a Taylor tail but more than one spin family can carry it.
kind: bound
field: Dispersive bootstrap
status: conditional
checked: CHECKED by Codex for the leakage ratio and a Cauchy radius correction
source: https://arxiv.org/pdf/2612.41357 · Appendix G.1–G.3, (G.4)–(G.12), printed pp. 95–98
found: 2026-12-26
---

## Statement

**PROVED** given the two sum rules. For each sufficiently large integer $k$, take families $E,B$ with nonnegative summable weighted contributions on integer spins $J\ge k$. Write $S_F(c)=\sum_{X\in F}\omega_{X,k}c_{J_X,k}$, $\omega_{X,k}\ge0$, and
$$a=(2k+1)/(k+1)-k/[J(J+1)],\qquad b=1/(k+1)-k/[J(J+1)].$$
Suppose $S_E(a)+S_B(b)=A+o(1)$ and $S_E(b)+S_B(a)=C+o(1)$. Then $S_E(a)\to A$, $S_B(a)\to C$, both limits are nonnegative and a strictly positive limit forces unbounded contributing spins in that family. For the paper's single vector exchange the inputs are $A=\lambda_1(2\lambda_1+3\lambda_2)/2$, $C=\lambda_1(2\lambda_1+\lambda_2)/2$.

## Why it works

**CHECKED.** $0\le b\le1/(k+1)$ and $a=b+2k/(k+1)\ge(2k+1)b$. Hence the contamination of the first sum by $B$ is at most the second sum divided by $2k+1$, and conversely. No termwise limit is needed. The paper combines opposite transverse polarizations to get these coefficients and uses the nearest crossed-channel pole to specify the two limits.

## Limits

A remainder holomorphic in $|t|<R$, $R>1$, gives coefficient bounds $O_r(r^{-k})$ at every $1<r<R$. The boundary rate $O(R^{-k})$ needs extra control. Positivity above threshold and the absence of high spins below it matter. I did not verify the full amplitude assumptions, vertex algebra or numerical exclusions.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), untested.** Look for two positive combinations of twisted traces with provably small relative contamination. Test a neutral excitation contributing equally to both. If it survives at leading order the decoupling premise fails. The paper presupposes spectral input and large rank.
