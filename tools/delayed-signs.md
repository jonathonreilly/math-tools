---
name: A delayed sign transform with a uniform Fisher cost
does: Bounds every prefix of a delayed label-valued sum without multiplying its Fisher cost by an inverse amplitude.
use_when: The mask may see one fresh bit, mass can be deleted between steps, and many representatives share a quadratic budget.
kind: concentration
field: Martingale inequalities in harmonic analysis
status: proved
checked: Codex checked the energy decomposition, small remaining mass case, two-step remainder and sign timing by hand. The later list selection and assembly are not certified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Almost-everywhere-Fourier-convergence-in-L-log-L-September-23-2026/paper.pdf §8.1 and §§8.3–8.4, energy drift, innovations and delayed norm estimate
found: 2026-12-26
---

## Statement

**PROVED** run estimate in abstract notation. Work in finite depth with a filtration $\mathcal F_j$ and signs $r_{j+1}$ conditionally fair given $\mathcal F_j$, revealed at $j+1$. Include one final extra sign. On a fixed label measure space at each included step the current mass $M\ge0$, complex moment $f$ and two possible children $M_\pm,f_\pm$ are $\mathcal F_j$-measurable. The current pair is their arithmetic average, $|f|\le M$, $|f_\pm|\le M_\pm$, $\int M\le2$. Select the child by $r_{j+1}$, then to reach the next state delete $(k,l)$ with $0\le k\le M_{\rm child}$, $|l|\le k$, retaining the same domination in the remainder. Charge $\xi=\int k$. All processes are measurable, with finite label integrals. Allow a contiguous run started and ended predictably, meaning step $j$ is included by decision at $\mathcal F_j$.

Set $D=(M_+-M_-)/2$, $a=(f_+-f_-)/2$, $v=f/M$, $G=\int M|v|^2$, $J=\int D^2/M$, with zero ratios at zero mass. Define child versions in the same way. Fix $0<b\le1$ and a fixed numerical constant $C_0$. Each included step has $\max(G_+,G_-)\le C_0 b^2$ or is marked exceptional before its sign. For a common scalar mask $|\epsilon_j|\le1$ measurable at $\mathcal F_{j+1}$, conditionally at the start, with failure probability at most $C e^{-t}$, $t\ge0$, simultaneously for all prefixes $P$,
\[
 \int\left|\sum_{j\in P}a_j\epsilon_j r_{j+2}\right|
 \le C\sum_{j\in P}J_j+
 C b^{-1/2}\left(1+\sum_{\rm between}\xi+\#\{\text{exceptional steps in }P\}\right)
 + C b^{1/2}t .
\]
The constant depends only on $C_0$. Between-step deletions are counted inside the prefix. The key is the coefficient of $\sum J_j$.

## Why it works

Let $g_z=\frac12\sum_\pm M_\pm|v_\pm-v|^2$, $g=\int g_z$. Then $|a-vD|^2\le M g_z$, $(\int |a|)^2\lesssim GJ+g$, and the selected child has energy $G+g+r_{j+1}U$, where $U=(G_+-G_-)/2$ and $|U|^2\lesssim\max G_\pm(J+g)$. Expand around $v$ and use Cauchy–Schwarz. Deletion costs at most $3\xi$ by maximizing $\int(2\Re(\bar\gamma f)-|\gamma|^2 M)$ over $|\gamma|\le1$.

For predictable real coefficients $c_i$ the sign sum on every prefix is bounded by $\theta\sum c_i^2/2+t/\theta$ outside probability $e^{-t}$, by the exponential supermartingale. Telescope energy using this on the negative noise at nonexceptional steps with $\theta$ a small constant times $1/b$. Absorb the resulting small multiple of $\sum g$. Thus $\sum g\lesssim 1+\sum\xi+\#\mathrm{exceptions}+b(\sum J+t)$.

Split output steps by parity. For each parity group the jumps in consecutive pairs. At a pair start let $W$ be that parity's accumulated output and track the norm of $X=(W,f_0,\lambda M_0)$, $\lambda=\sqrt b$. With signs $r,r'$ and intervening deletion the increment through the second child before its deletion is
\[
 \Delta=(a_0\epsilon_j r',\,ra_0-l+r'a_1,\,\lambda(rD_0-k+r'D_1)).
\]
Use $|X+\Delta|\le |X|+\langle X/|X|,\Delta\rangle+|\Delta|^2/(2|X|)$ in real coordinates. At zero starting mass the increment vanishes. Use the full lower bound $M_0\sqrt{|v_0|^2+\lambda^2}$ for $|X|$. In $a_i=v_0D_i+(v_i-v_0)D_i+(a_i-v_iD_i)$ the first term costs $O(J_i)$ since $M_1\le2M_0$ and $|v_0|^2/\sqrt{|v_0|^2+\lambda^2}\le1$. The remaining integrated costs are $O((g_0+g_1+\xi)/\lambda)$. Indeed
\[
 M_1|v_1-v_0|^2\le4g_{0,z}+8k.
\]
When at least half the selected child was deleted use $M_1\le k$ and $|v_1-v_{\rm child}|\le2$. Otherwise use $M_1(v_1-v_{\rm child})=kv_{\rm child}-l$.

In the integrated linear term the coefficient of $r$ is known at pair start, that of $r'$ after $r$. Their squared sum is $\lesssim\sum_{i=0,1}((\lambda^2+G_i)J_i+g_i)$. Apply the prefix sign bound at $1/\lambda$, charge exceptional steps using $G,J\le2$, and insert the drift bound. An unmatched last output costs at most two. This also avoids conditioning the first sign on survival to the second.

## Limits

The later sign must be fresh. A mask allowed to see it could erase cancellation. This controls a predictable run and all its prefixes. Selecting arbitrary intervals after looking at the path needs the separate checkpoint argument in §8.5.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, untested.** Try a binary reveal of a conditional slab law with gauge-invariant bounded moments. First check if the actual correction has the delayed transform form and if the summed Fisher cost stays bounded as the slice is refined. A mask depending on the second bit, or a charge per face link, kills this route. Fair bits alone cannot distinguish U(1).
- Endpoint estimates for polynomial Carleson operators (2026-12-26) — **ARGUED, open.** Test whether a polynomial-phase representative permits a common mask over labels after a one-bit delay. Phase-dependent masks chosen from later jumps would invalidate the estimate.

