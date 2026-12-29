---
name: Ordered damping ratios in two triangular chains
does: Prove one simple crossing in a fugacity by first ordering logarithmic derivatives, then the ratios of the two sets of coefficients.
use_when: Two positive backward chains have almost matching feed rates and the parameter enters only through positive powers.
kind: rigidity
field: Quantum optics
status: proved
checked: CHECKED by Codex by differentiating the ratios and recomputing the adjacent-rate numerator.
source: https://github.com/DelicateNorman/dicke-pair-onset/blob/f1d53528e6ae74069430aa1a82288b7762e493ba/proof.pdf §§4–5, equations (4)–(5), pp. 5–6
found: 2026-12-28
---

## Statement

PROVED. Fix an integer $N\ge2$, $1\le k\le N$, $h_k=k(N+1-k)$, $\gamma_k=1-(N-k+1)^{-2}$. Start $f_k(0)=g_k(0)=k(N-k)$ with $f_0=g_0=0$ throughout, and evolve
\[
 f'_k=h_k(f_{k-1}-f_k),\qquad g'_k=-(h_k-1)g_k+h_k\gamma_k g_{k-1}.
\]
At each $\tau>0$ the ratio $\sum_k\binom Nk g_k x^k/\sum_k\binom Nk f_k x^k$ strictly decreases from $e^\tau$ to zero as $x$ increases from zero to infinity, crossing one simply.

## Why it works

For $k<N$ set $A_k=h_k f_{k-1}/f_k$, $L_k=N+f'_k/f_k=A_k-(k-1)(N-k)$. Differences of $L'_k=A_k(L_{k-1}-L_k)$ for $k\ge2$ have nonnegative upstream feed. The initial values $(k-1)(2+1/(N-k))$ increase, with $L_1=0$. Thus $U_k=A_k/(N-k+1)^2$ strictly increases. CHECKED writing $d=N-k\ge2$ the contribution from $(k-1)d/(d+1)^2$ to the adjacent difference has numerator $k(d^2-d-1)+d^3$ over $d^2(d+1)^2$.
 
Now $R_k=e^{-\tau}g_k/f_k$ starts at one for $k<N$, has initial slope $-U_k(0)$ and satisfies $R'_k=A_k(\gamma_k R_{k-1}-R_k)$ for $2\le k<N$. At a first equality of neighbors the derivative of their difference is at least $(U_{k+1}-U_k)R_k>0$. Also $R_1=1$, $R_N=0$ at positive times. Differentiating the weighted mean of $e^\tau R_k$ in $\log x$ gives its strictly negative covariance with $k$.

## Limits

There is no monotonicity in time from this argument. The source's additional sign calculations only cover $2\le N\le32$ and were not replayed here.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED test whether normalized moment profiles on the small and doubled tori are ordered before attempting a temperature comparison. Equal first moments do not supply the triangular feed. A single reversed adjacent ratio breaks the strict ordering approach. See the window test in the coverage report.
- Dicke no-return question (2026-12-28) — PROVED the excitation threshold at fixed time is unique. Time monotonicity and positivity of the complementary block remain separate at general size.
