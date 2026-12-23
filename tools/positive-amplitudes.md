---
name: Positive amplitudes for oscillatory character weights
does: Apply a one-sided quadratic inequality to a signed character and rule out a positive smoothed mean.
use_when: The available inequality accepts only positive weights, while the desired detector changes sign.
kind: rigidity
field: Artin L-functions and harmonic analysis
status: proved
checked: Codex rederived the shifted-factor expansion, the summation costs and the finite-length test.
source: https://github.com/lsernau/abc-lean/blob/6b1a33c1a329/src/New/Zeta/Artin/Positivity.lean, HasLadderBound.mul, exists_add_re_mul and nonpos_of_hasSmoothMean
found: 2026-12-22
---

## Statement

**PROVED** (real feature formulation). For $N\ge2$, $x\ge x_0>0$ and arbitrary labels $\tau_i$ in a finite group $G$, suppose for every $y_i>0$,
$$\sum_{0\le j<i<N} y_i y_j e(\tau_j\tau_i^{-1},(i-j)x)
\le C\sum_{i=0}^{N-1}y_i^2((i+1)x+\log N).$$
Take real $e$, locally integrable in time, $C\ge0$ independent of the parameters. Let $K_{ij}=\langle f_i,f_j\rangle$ with $f_i\in\mathbb R^r$, $|(f_i)_k|<B_k$, and $K_{ii}\le R$. Put $D=\sum_k B_k^2$. The same bound holds with each summand on the left multiplied by $D+K_{ij}$ and constant $C(D+R)$.

In particular let $K_{ij}=\Re[\chi(\tau_j\tau_i^{-1})e^{i\omega(i-j)x}]$ for a unitary representation character and real $\omega$. If the uniform group mean of $e(\cdot,t)$ has smooth mean zero, the group average of $\Re(\chi(\cdot)e^{i\omega t}) e(\cdot,t)$ cannot have a positive smooth mean. Smooth mean $m$ here means $\int w(Ts)p(s)\,ds\to m$ for every smooth probability density compactly supported in $(0,\infty)$.

## Why it works

**CHECKED** Apply the inequality to each $y_i(B_k\pm(f_i)_k)/\sqrt2$ and add. Real and imaginary parts of entries of the phased unitary matrices give the features (take the phase of matrix $i$ to be $-\omega ix$). Average independent uniform labels, which removes the shift in the smooth mean. For a density supported inside $(1/2,1)$ integrate the inequality with step $xs$. If the mean were positive, choosing one large $x$ would bound every smoothed lag from below by the same $\eta>0$. Use $y_i=1/(i+1)$, $H=\sum y_i$, $B=\sum y_i^2\le2$. Then
$$\eta(H^2-B)/2\le C(D+R)(xH+B\log N),$$
impossible as $N$ grows. The arithmetic input from the source is a multiscale upper bound and a prime-error formula turning a pole into a positive mean. I have not rebuilt either.

## Limits

The background mean must be controlled independently. A nonpositive mean gives no exponential rate. Constants depending polynomially on the number of levels can erase the gain.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. For centre labels ±1 the shift adds the untwisted component. Check a two-state transfer operator with both states neutral. The difference of twists is identically zero even with arbitrarily small gap. The proposed neutral-gap test fails. The device remains useful for estimates of a charged sector.
- Artin holomorphy (2026-12-22) — PROVED in the cited development after excluding poles away from the line. The plain mean vanishes there by a separate zeta input.
