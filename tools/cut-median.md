---
name: Median smoothing at a geometric stopping time
does: Smooth stationary ℓ₁ data with simultaneous control of approximation error and one-step energy.
use_when: A linear resolvent loses dimension and the cost is squared total variation.
kind: bound
field: Metric geometry and probability
status: proved
checked: CHECKED by Codex by a different quartic estimate and jump count. Extension theorem not checked.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Metric-Markov-Cotype-Two-of-l1-October-5-2026/l1-markov-cotype.pdf §§2–5, Lemma 3.1, Corollary 3.2 and §5.3
found: 2026-12-22
---

## Statement

**PROVED** Let $P$ be stochastic on a finite set, $\pi P=\pi$ a probability, $X$ a stationary walk, $x_i\in\ell_1(\mathbb R)$ and $t\ge1$ an integer. Put $p=1/(1+t)$ and $G=p\sum_{s\ge0}(1-p)^sP^s$. At $i$ take three independent samples from row $i$ of $G$. Let $y_i$ be the expected coordinatewise median of their $x$ values. With $D_s=\mathbb E\|x_{X_s}-x_{X_0}\|_1^2$,
\[
 \mathbb E\|x_{X_0}-y_{X_0}\|_1^2+
 t\mathbb E\|y_{X_0}-y_{X_1}\|_1^2
 \le 108\sum_{s\ge0}p(1-p)^sD_s
 \le 3024\,t^{-1}\sum_{s=1}^tD_s .
\]
Detailed balance is optional. **CHECKED** The same construction allows $18$ and $504$ respectively by the argument below.

## Why it works

**PROVED** Encode each coordinate by all upper level cuts between consecutive observed values, weighted by their gaps. Call the bit vector $z_i$. The minimum plus the sum of gaps for the active cuts reconstructs the coordinate. Reconstruction is contractive in weighted $\ell_1$ and $\|z_i-z_j\|_{2,w}^2=\|x_i-x_j\|_1$. Cuts with the same membership can be combined, keeping the vector of individual gaps for reconstruction. Median on a cut has expectation $\phi(h)=3h^2-2h^3$ at success probability $h$.

**CHECKED** Use weighted norms, $a=u-e$ for any binary $e$, $d=v-u$, $u,v$ in the unit cube. Put $A=\|a\|_2^2$, $B=\langle a,d\rangle$, $C=\|d\|_2^2$. The remainder after subtracting the linear part of $\|u-e\|_2^4$ is $R=2AC+(2B+C)^2$. Since $|\phi'(r)|\le6|r-e_j|$ and each coordinate stays on one side of its bit, integration gives
\[
 \|\phi(v)-\phi(u)\|_1^2
 \le9\Big(\sum_j w_j|d_j||2a_j+d_j|\Big)^2
 \le9C(4A+4B+C)\le18R.
\]
The last slack is $9[(2B+C)^2+4B^2]$. Keeping the two ends together here improves the paper's constant.

While alive attach $(Gz)_i$ to state $i$. Kill with probability $p$ and reveal $z_i$, else take one $P$ step. This is a martingale by the resolvent identity. Center at $e=z_{X_0}$, telescope the expected remainders and drop the initial potential. Death pays one approximation cost and survival pays $(1-p)/p=t$ transitions by stationarity. For $S$ the geometric step count, write $S=tJ+r$. With $W=t^{-1}\sum_{s=1}^t D_s$, subadditivity of $\sqrt{D_s}$ gives $D_t\le4W$ by averaging splits. Now $\mathbb EJ^2\le3$, $\Pr(r=k)\le2/t$ and $\mathbb ED_S\le2D_t\mathbb EJ^2+2\mathbb ED_r\le28W$.

## Limits

The output can leave the span or probability simplex. Three distinct unit vectors give median zero. A subsequent normalization needs separate control. **CITED** The extension consequence uses the Mendel–Naor theorem. Neither that input nor any extension constant was verified here.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** Smooth a vector of gauge-invariant predictions on a finite stationary boundary chain before estimating squared changes. First test a one-hot label with $m$ equiprobable endpoint classes. **CHECKED** Its smoothed mass is $3/m-2/m^2$, killing uniform renormalization as $m$ grows. Use unconstrained scores or retain a lower mass bound. Stationarity alone also holds for U(1) and supplies no gap.
- **ARGUED · Lipschitz extension (2026-12-22).** Try an analogous smoothing for trace-class targets. The first obstacle is a noncommuting replacement for the nested scalar cuts. Untested.
