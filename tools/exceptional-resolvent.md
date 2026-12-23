---
name: Diagonal resolvent tails from a partially damped inverse
does: Concentrate large true resolvent diagonals on an exceptional set with a cost independent of propagation depth.
use_when: A partial damping estimate propagates locally and missing sites can be covered before integrating energy.
kind: bound
field: Spectral theory
status: proved
checked: Codex rederived the compressed inverse argument and obtained a projection bound with explicit constant 65
source: https://hexagonmath.org/2612.05938v1 §12, Lemma 12.1 and (85), pp. 63–65
found: 2026-12-22
---

## Statement

PROVED mechanism, CHECKED quantitative version. Let $H$ be finite Hermitian, $E$ real, $t>0$, $G$ a set of coordinates with complement $B$, $P_G$ its projection. Write $R=(H-E-itI)^{-1}$, $q_i=\Im R_{ii}=t\|R\delta_i\|^2$. Suppose $Z=(H-E-itP_G)^{-1}$ exists and $t\|Z_{G,i}\|^2\le L$ for every $i\in G$, $L\ge0$. Then
$$
\sum_{q_i>4L} q_i\le65\sum_{i\in B} q_i .
$$
If these conditions hold almost everywhere on an energy interval with common $L$ and $B(E)\subseteq B_0$ for a single set, the integral on the left is at most $65\pi |B_0|$ pathwise, even for random $H,B_0$.

## Why it works

CHECKED. The imaginary part gives $\|Z_{GG}\|\le1/t$. Put $Y=I_B+itR_{BB}$. It is invertible by the determinant identity, and $W=(Z-R)_{GG}=-itR_{GB}Y^{-1}R_{BG}$. Split the inverse at singular value $1/2$ of Y. Bad directions have $t\|R_{BB}v\|\ge\|v\|/2$, so their count is at most $4t^2\|R_{BB}\|_{\rm HS}^2$. Project the **output** onto the range of the bad contribution. There use $\|W\|\le2/t$. On its orthogonal complement only the good term remains, of Hilbert–Schmidt norm at most $2\|R_{BG}\|_{\rm HS}$. Thus
$$
 \|W\|_{\rm HS}^2\le16\|R_{BB}\|_{\rm HS}^2+4\|R_{BG}\|_{\rm HS}^2 .
$$
A large column in G satisfies $q_i/2\le t\|R_{B,i}\|^2+2t\|W_{\cdot i}\|^2$. Sum, use $t\|R_{B,*}\|_{\rm HS}^2=\sum_B q_i$ by normality and add B itself. The two coefficients before adding B are 64 and 18. Each spectral atom integrates with mass $\pi$ times its weight.

## Limits

PROVED input route in §12. For nearest-neighbor hopping, solve the equation one step ahead to express a value in terms of six forward successors and a source. If every length-n forward path hits a damped set, two propagations, first on columns and then rows, cost exponentially in n for L but leave the tail prefactor fixed. I did not verify the probabilistic construction furnishing such sets. Small exceptional cardinality at each energy alone does not bound the mass of moving peaks.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED. Open as a diagnostic on a separator operator with a specified basis. First bound the **unnormalized** total exceptional weight. A vanishing fraction of sites still permits one whole slow mode. A single unobserved diagonal eigenvector kills any inference of a gap from density control alone.
- Anderson transition (2026-12-22) · ARGUED. For other disorder laws try an energy-independent bad set and a forward propagation bound before changing the real-axis limit argument.
