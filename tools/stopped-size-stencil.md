---
name: Moving a stopped comparison through integer sizes
does: Control a smooth size average using a combined clock derivative and a forward difference, even when estimates stop at a threshold.
use_when: The two derivatives cancel and individual sizes are rough or only exist at integers.
kind: comparison
field: Spin glass fluctuations
status: proved
checked: CHECKED by Codex by moving the stencil to the weights and deriving the normalized first-exit bound. Lean checks the finite flux identity used in coverage.md. The model-specific increment estimates were not verified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-low-temperature-Sherrington-Kirkpatrick-free-energy-limiting-law-September-24-2026/The-low-temperature-Sherrington-Kirkpatrick-free-energy-limiting-law-September-24-2026.pdf §4, integer smoothing and dyadic comparison (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-low-temperature-Sherrington-Kirkpatrick-free-energy-limiting-law-September-24-2026/build/sections/04-reduction.tex#L173-L316)
found: 2026-12-28
---

## Statement

PROVED in the paper for a centered log transform. CHECKED here in the following normalized form. Let $\rho\ge0$ be a $C^{r+1}$ density supported in $[-1,1]$, $r\ge1$ an integer, $D\ge1$ fixed and sufficiently large. For a real absolutely continuous center $n(t)$ on $[0,T]$, normalize $w_m=D^{-1}\rho((m-n)/D)$ to probabilities $p_m=w_m/\sum w$. Let $F_m(t)$ be absolutely continuous on the finite range of integers used. Put $A=\sum p_m F_m$, $\delta F_m=\sum_{j=0}^r c_jF_{m+j}$, where $\sum c_jj^k=\mathbf1_{k=1}$ for $0\le k\le r$ (constant moment zero).

Let $B(t)$ bound the oscillation of $F$ on $|m-n|\le D+r$. Suppose $B\le b$ and for some integrable $h\ge0$,
$$
\sum_m p_m\mathbf1_{F_m\le H+b}\,|\dot F_m+\dot n\,\delta F_m|\le h(t)
$$
almost everywhere. With $C=C(r,\rho)$, if
$$E=\int_0^T (h+C|\dot n|B D^{-r-1})\,dt < H-A(0),$$
then $|A(T)-A(0)|\le E$. Any two active endpoints differ by at most $E+B(0)+B(T)$. If only one small final value is needed, $\min_{p_m(T)>0}F_m(T)\le A(0)+E$.

## Why it works

CHECKED. The coefficient on $F_m$ after moving the stencil is $\sum_j c_jw_{m-j}$. Taylor expansion gives $\partial_n w_m$ with error at most $D^{-r-2}\|\rho^{(r+1)}\|_\infty\sum |c_j|j^{r+1}/(r+1)!$. There are at most $2D+2r+2$ terms. The Riemann sum denominator is at least $1/2$ for large $D$. In differentiating its quotient subtract $A$ from every $F_m$ in the weight derivative. This removes the denominator error and replaces the supremum by oscillation. While $A\le H$, every active value passes the stop. Integrate up to a hypothetical first contact to contradict the strict margin.

## Limits

PROVED application. At $n=Ne^t$, $x=N^{-1/6}$, $D=x^{-1/2}$ and $F_m=sm\psi_m$, the paper uses $sn$ on the combined increment. There is an extra $s(m-n)\dot\psi_m$ term. Its integrated cost and the endpoint oscillation must be small. Increasing stencil order cannot fix those. The cancellations giving the small combined increment are separate work in §§5–10.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED · open. Take $F_m=\Phi_2(m;\beta(t))$ and transport the size with the running coupling. The October criterion permits one active endpoint within the physical cap. Test **signed** transport on a window before bounding the two terms separately. A bound on local oscillation from adding a whole layer can grow like $m^3$ and ruin the stop. See coverage.md for an alternative using a bounded function of the defect and for the abelian control.
