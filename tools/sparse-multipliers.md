---
name: Clique recursion with unbiased sparse multipliers
does: Preserve every vertex weight in expectation while suppressing pair mass, then test an entropy maximizer by raising one set and deleting another.
use_when: Taking independent multipliers would preserve the very quadratic term one needs to suppress.
kind: comparison
field: Extremal combinatorics
status: proved
checked: CHECKED by Codex by solving the recursion, normalizing all parts and expanding the variational test.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Logarithmic-Independence-Bound-for-Clique-Free-Graphs-September-25-2026/paper.pdf §2, random multipliers and cross-mass estimate | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Correspondence-Coloring-Graphs-with-a-Forbidden-Clique-October-5-2026/correspondence-coloring-forbidden-clique.pdf §2, sparse multipliers and local cross estimate
found: 2026-12-26
---

## Statement

**PROVED.** Let \(G\) be finite simple \(K_r\)-free, integer \(r\ge2\), with positive weights \(w_v\), total \(s\) and unordered edge mass \(M(w)=\sum_{uv\in E}w_uw_v\). For \(0<\epsilon\le1/2\) a finitely supported joint law satisfies
\[
 0\le m_v\le2^{r(r-2)}\epsilon^{-(r-2)},\qquad
 E m_v=1,\qquad E M(wm)\le\epsilon s^2 .
\]
If instead the weights are chosen to maximize \(F(w)=\sum_v w_v(1-\log w_v)-M(w)\) over nonnegative weights, they are positive. For \(x\ge1\), \(w(S),w(D)\le e^x\),
\[
 e_w(S,D):=\sum_{i\in S}\sum_{j\in N(i)\cap D} w_iw_j
 \le16r^2 w(S)\left(x+\log^+\frac1{w(S)}\right).
\]
Use zero at \(w(S)=0\). Overlap is allowed.

## Why it works

Remove successive remaining open neighbourhoods of mass \(s_i>\epsilon s/4\), always using the initial \(s\). They exclude \(K_{r-1}\). The remainder has edge mass at most \(\epsilon s^2/8\). If nothing was removed, take all ones. Otherwise choose the remainder with probability \(1/2\) even when empty, or part \(i\) with probability \(p_i=s_i/(2\sum_j s_j)\). Zero everything else. Double the remainder if chosen, or recurse within the chosen part at precision \(\epsilon/4\) and divide by \(p_i\). Stop at \(r=2\).

**CHECKED.** The edge expectation costs at most \(\epsilon s^2/4+\sum_i\epsilon s_i^2/(4p_i)\le3\epsilon s^2/4\). The multiplier exponent of two increases by \(3+2(r-3)=2r-3\), precisely the increment of \(r(r-2)\).

The objective tends to minus infinity at infinity, and the right derivative at a zero weight is infinite. At a maximizer \(-\log w_i=w(N(i))\), so
\[
 0\le F(w)-F(q)=\sum_i w_i f(q_i/w_i)+M(q-w),\qquad f(t)=t\log t-t+1.
\]
For disjoint sets take \(u=w(S)>0,\ v=w(D),\ x'=\max(x,\log(1/u)),\ K=e^{4x'}\). Apply the multiplier law on \(S\) at \(\epsilon=K^{-2}\), set \(q_i=w_i(1+K m_i)\) there and zero on \(D\), unchanged elsewhere. The expected quadratic cost is at most \(u^2+v^2/2-Ke_w(S,D)\). Use \(f(1+y)\le y\log(1+y)\) and the multiplier cap. Dividing by \(K\) gives at most \([7+8(r-2)+(1+r(r-2))\log2]x'u\le4r^2x'u\). Randomly separate overlapping sets by a fair bipartition, retaining each directed edge with probability \(1/4\).

## Limits

No pointwise preservation of total weight. Stationarity alone does not imply the variational inequality. The cap grows rapidly with \(r\). I did not check the cited earlier versions of the potential.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26), no direct use.** A graph of overlapping loop supports can contain arbitrarily many loops through one link. A cutoff-independent clique bound fails for that representation, and mean preservation does not preserve Boltzmann products.
- **ARGUED — off-diagonal Ramsey numbers \(R(4,t)\), untested for sharper constants.** Apply at the optimizing weights and test whether the neighbourhood deletion cost can be sharpened in a graph without a large independent set.
