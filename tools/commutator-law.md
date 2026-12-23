---
name: Compare a step law with its commutators
does: A central random walk has a quantitative spectral gap if the commutator law dominates a fixed fraction of the moving step law.
use_when: Noncommuting increments have enough angular spread to survive a change of order.
kind: decay-and-gaps
field: Compact-group probability
status: conditional
checked: Codex derived the measure comparison and quaternion density by hand. Lean checked scalar consequences and the endpoint arithmetic.
source: Original deduction in ../transfer-test.md from bridge-swaps.md, prompted by https://arxiv.org/html/2610.17090v1 §§8.4.4 and 9.4.1
found: 2026-12-22
---

## Statement

**CHECKED** by hand. On a compact metrizable group let $\kappa$ be a symmetric central probability, $P$ right convolution by it and $K=(I+P)/2$ on Haar $L^2$. Suppose the law $\eta$ of $b^{-1}aba^{-1}$ for independent $a,b\sim\kappa$ dominates $\beta\kappa$ as measures, $0<\beta\le1$. Then off the fixed space
\[
 \|K\|\le\sqrt{\frac{16-\beta}{16+\beta}} .
\]
The estimate includes continuous spectrum. Constants exhaust the fixed space if the support generates a dense subgroup.

On SU(2), take $a=\cos r+\mathbf n\sin r$ in unit quaternions, with $\mathbf n$ a uniform imaginary unit independent of $r$, and $r$ uniform on $[\pi/3,\pi/2]$. Then $\beta=1/10$ works, giving $\|K\|_{1^\perp}\le\sqrt{159/161}$.

## Why it works

Use a stationary two-step walk with operator $K$. Write $Q=\langle f,(I-P)f\rangle$ and $B=\langle f,(I-K^2)f\rangle$. Then $Q-B=\|(I-P)f\|^2/4$. In the [two-swap comparison](bridge-swaps.md), the two independent increments are both drawn from $\kappa$ with probability $1/4$. Otherwise the commutator is trivial. Hence the third squared difference is
$J=\frac14\int\|f(\cdot g)-f\|_2^2\,d\eta(g)\ge\beta Q/2$.
Consequently $A\ge(1/2+\beta/32)B$ and [midpoint variance](bridge-variance.md) gives the rate. A fixed vector has zero average squared translation difference and is fixed throughout the support by strong continuity.

**CHECKED** angular calculation. Given angles $r,s$, put $U=\sin r\sin s$. The axis dot product $t$ is uniform on $[-1,1]$. Since conjugating by $a$ rotates the axis of $b$ through $2r$, the real part of $b^{-1}aba^{-1}$ is $1-2U^2(1-t^2)$. Thus the commutator angle $\gamma$ satisfies $\sin(\gamma/2)=U\sqrt{1-t^2}$. Differentiating the distribution of $|t|$ gives the angle density
\[
 \frac{\sin\gamma}{4U^2\sqrt{1-\sin^2(\gamma/2)/U^2}}
 \quad(0<\gamma<2\arcsin U).
\]
Throughout the proposed interval $U^2\ge9/16>1/2\ge\sin^2(\gamma/2)$. The density exceeds $1/5$ since $\sin\gamma\ge\sqrt3/2>4/5$. Its length $\pi/6>1/2$ gives domination of one tenth of the uniform law. Conjugation invariance gives the same uniform conditional axes away from the center. The support has interior and generates the connected group.

## Limits

For the moving law concentrated on one conjugacy class at a small angle $r>0$, the commutator angle is at most $2\arcsin(\sin^2 r)<r$ for small $r$. More sharply, for the fundamental character of norm one,
$J=(2/3)\sin^4r$ and $B=1-((1+\cos r)/2)^2$. Thus even the weaker form comparison $J\ge\text{const}\cdot B$ fails uniformly as $r\to0$. This tests the swap proof, not the necessity of measure domination.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED, open only after coarse graining.** Look for a physical-scale conditional law broad in two independent color directions, then pay for the dependence of the reordered increments on the exterior. A narrowing angle law or pure gauge motion defeats this test immediately. Wilson bridges do not come with independent central increments.
- Abelian control (2026-12-22) — **CHECKED.** The commutator law is a point mass at the identity. No nontrivial moving law passes this domination test.
