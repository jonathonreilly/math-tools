---
name: Kac comparison uniform down to small attraction masses
does: Approximates a physical long-range attraction by a density transform even at reference coexistence.
use_when: Many successive ranges must fit one pressure error budget and the maximizing density need not be unique.
kind: multiscale
field: Continuum statistical mechanics
status: proved
checked: Codex checked the box estimates and derived a mass-weighted refinement by hand. The refinement is separate from the source theorem.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-continuum-temperature-singularity-for-a-radial-pair-potential-September-24-2026/paper.pdf §3, single attraction for the divergent core · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-radial-continuum-phase-transition-with-algebraic-decay-September-24-2026/paper.pdf §§2–5, quantitative range theorem and §7, scale schedule
found: 2026-12-22
---

## Statement

**PROVED** in row 10. Use the bounded continuous core $\psi_t$ specified below. Set $b=1/4$, let $p$ be the limiting packing number per volume at unit separation in three dimensions and $A=3/(2p)$. For nonnegative radial $C^1$ unit-integral $w$ supported on the unit ball put $w_R(x)=R^{-3}w(x/R)$. Require $t>1$, $2(1+10^{-3})e^{-t}<1$, $t/3456>4(A+1)$ and $t^2/8\ge8t(A+1)(2/b+5)^3\|w\|_\infty$. The core equals $t^2$ on $[0,e^{-t}]$ and $[(1+10^{-3})e^{-t},1]$, zero on the middle third of the small intervening shell and from $1+1/t$ onwards, affine in the remaining gaps.

For $R_0\ge2$, $1\le R_j\le R_0$, $\alpha_j\ge0$, $a>0$, $\sum\alpha_j+a\le A+1$ take $\varphi_0=\psi_t-t\sum\alpha_j w_{R_j}$, allowing countably many terms. Write $Q_\varphi$ for the free-cube limit of log grand partition function divided by $t$ times volume, at activity $e^{th}$, inverse temperature $\beta>0$, with particle factorials and Lebesgue measure. For each compact parameter set and all sufficiently large $R/R_0$,
\[
 \left\|Q_{\varphi_0-ta w_R}-\sup_u
 \{Q_{\varphi_0}(\beta,h+\beta au)-\beta a u^2/2\}\right\|_\infty
 \le C\sqrt{R_0/R}.
\]
The threshold and constant depend on the fixed core, kernel and compact, uniformly in masses and ranges. The divergent-core companion proves a qualitative limit for a fixed reference.

## Why it works

**CHECKED.** In boxes of aligned side $s\asymp\sqrt{R_0R}$, interpolate away only cross-box reference interactions. Uniform second moments of the small-cell counts bound the cost by $O(R_0/s)$. Kernel supremum and infimum row sums times box volume equal $1+O(s/R)$ in the bulk. For the upper bound dominate the interaction by a sum of squared box counts. The quadratic stability tail allows a common density cutoff, and each remaining count is bounded by the reference grand sum at its own shifted field.

For the lower bound use independent grand boxes shifted by an active $u$ and drop same-box attraction. Jensen gives the reward $\beta a[-u d_s+(1-\eta)d_s^2/2]$, with $\eta=O(s/R)$ and bounded box mean density $d_s$. Completing the square leaves $-\beta au^2/2$ plus a nonnegative square and an $O(a\eta)$ loss. No phase selection or convergence of $d_s$ is needed.

## Limits

**PROVED** in row 10 with $R_{n+1}=R_n^2$, $a_1=A$, $a_n=R_n^{-1/16}$ thereafter. Errors $O(R_n^{-1/4})$ cost $O(R_n^{-1/8})$ after division by the next mass, yielding a stated tail $O(r^{-3-1/32})$. The theorem bounds pressure per volume. Bounded core matters for the signed deletion estimate. I did not reconstruct the complete existence proof for the thermodynamic limits.

**ARGUED · refinement, conditional on the paper's other estimates.** Keep the individual masses when deleting reference bonds. Each kernel has small-cell row bound $O(\alpha_j)$ and only $O(s^2 R_j)$ affected cells per box. The core costs $O(s^2)$ separately. Thus in both the deletion and reference finite-box estimates replace $R_0/s$ by $(1+\sum\alpha_j R_j)/s$. In the two kernel row errors retain $a$, since the upper density cutoff and the lower mean bound are independent of $a$. The count logarithm remains $O(\log(2s)/s^3)$. See the schedule in coverage.md. This observation concerns the bounded core only.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22) · failed for direct use.** Deleting interactions on a seam produces an area cost in log mass. Multiplying a per-volume bound by the fine volume loses the required order-one scale. Track a signed cancellation before any such estimate.
- **ARGUED · Single-species continuum transitions (2026-12-22) · open for shorter tails.** Test the weighted schedule against all support losses. A fixed positive lower bound on the added mass or a term $s/R$ without its prefactor $a$ would invalidate the improvement.
