---
name: Trace-preserving transport through an unbounded intertwiner
does: Transfer invariant projections through a measurable change of weights without assuming bounded similarity.
use_when: Logarithmic weights differ by a measurable coboundary with unbounded transfer function.
kind: comparison
field: Finite von Neumann algebras
status: proved
checked: Codex checked both trace inequalities, the shift sign and domain inclusion by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Invariant-projection-counterexamples-for-every-irrational-rotation-September-27-2026/paper.pdf §6, affiliated transport and relocation of logarithmic drops
found: 2026-12-22
---

## Statement

PROVED. In a finite von Neumann algebra $M$ with faithful normal tracial state $\tau$, let $H$ be injective, positive self-adjoint with all spectral projections in $M$. Let $A,B\in M$, $A\operatorname{Dom}H\subseteq\operatorname{Dom}H$, $HA=BH$ throughout that domain. If $p\in M$ projects onto an $A$-invariant space, the projection $P$ onto $\overline{H(p\mathcal H\cap\operatorname{Dom}H)}$ belongs to $M$, is $B$-invariant and $\tau(P)=\tau(p)$.

## Why it works

Commutant unitaries preserve the image and $B$ preserves it by intertwining. CHECKED. On $E_n=1_{[1/n,n]}(H)$, $H$ and $H^{-1}$ are bounded below. Polar decomposition on $p\wedge E_n$ gives $\tau(P)\ge\tau(p)+\tau(E_n)-1$. On $(1-p)\wedge E_n$ the **inverse** has image orthogonal to $P$ by self-adjointness, so $\tau(1-P)\ge\tau(1-p)+\tau(E_n)-1$. Injectivity lets $E_n\uparrow1$.

For orbit shifts with weights $e^{-g}$, $e^{-g_*}$ and base map $\sigma$, use $g=c+g_*+b\circ\sigma-b$ with finite measurable $b$. Multiplication by $e^{b(\sigma^k x)}$ on coordinate $k$ intertwines the first shift with $e^{-c}$ times the second. If both are bounded and the multiplication is affiliated, the formula itself gives domain preservation. To relocate a nonnegative cost $h$ use a partition of unity $\phi_n$ whose pieces move into the desired set after $n$ steps. Replacing $h$ by $\sum_n(h\phi_n)\circ\sigma^{-n}$ adds $d-d\circ\sigma$ with $d=\sum_n\sum_{r=1}^n(h\phi_n)\circ\sigma^{-r}$. For many such costs, summability of the measures of the translated supports suffices for almost-everywhere finiteness.

## Limits

No norm control or bounded inverse follows. An identity on an unspecified core does not justify intersecting with every invariant projection. The paper's complete weight construction was not checked.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, failed for spectral comparison without conditioning bounds. Multiplication by $R^k$ on a finite shift chain rescales the shift by $R$ while preserving tail ranks. The norm cost can diverge with chain length.
