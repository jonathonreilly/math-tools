---
name: A Gram test for a truncated square-root density
does: Bound Hellinger loss by projection error and a second moment in the output law.
use_when: Translations control high frequencies of the amplitude while retained observables have tractable products under the actual law.
kind: comparison
field: Information theory
status: proved
checked: CHECKED by Codex. Derived the Hellinger and centered bounds. Lean checked identities in work/Affinity.lean and the positive fit argument in work/PositiveFit.lean.
source: https://hexagonmath.org/2612.09654v1 §3, variation lemma, second moment under the output law. Hellinger improvements derived here.
found: 2026-12-28
---

## Statement

PROVED mechanism for characters. CHECKED extension. For probabilities $P\ll Q$ set $g=\sqrt{dP/dQ}$ and let $u$ be its real $L^2(Q)$ projection on a closed space $V$, with $u\in L^2(P)$. Write $t=\|g-u\|_Q^2$ and $h=1-E_Qg$. Then
\[
2h\le 2t+E_Pu^2-E_Qu^2 .
\]
If $E_Pw^2\le(1+\xi)E_Qw^2$ on $V$, this gives $h\le t+\xi(1-t)/2$. If $1\in V$ there is another test. For all $Q$-centered $w\in V$ require only $E_Pw^2\le(3/2)E_Qw^2$ and $|E_Pw|\le b\|w\|_Q$. Then
\[
2h\le5t+16b^2.
\]
CHECKED stronger option. Suppose $1\in V$ and $u\ge0$ almost everywhere. Retain only the centered mean bound, with **no second-moment upper bound under $P$**. Then
\[
2h\le3t+b^2.
\]
It is enough that $u$ is integrable under $P$ and the mean bound holds for $u-E_Q u$. Conditional expectations of $g$ are nonnegative. For other spaces check the sign.

The paper bounds $\int|dP-dQ|$ by $\sqrt t+\sqrt{t+\xi}$ for its nonnegative row-sum error $\xi$.

## Why it works

PROVED mechanism. With $Q$ uniform and retained real sign characters, the Gram entries under $P$ are Fourier coefficients at pairwise differences. An absolute off-diagonal row sum $\le\xi$ suffices. For an involution preserving $Q$, the squared norm of the odd part of $g$ is half the affinity loss between $P$ and its translate. Summing these losses controls energy above a weight cutoff.

CHECKED improvement. $E_Qgu=1-t$. Integrate
\[
(g-u)^2+(gu-1)^2-(g-1)^2=(g-1)^2u^2+2g(u-1)^2.
\]
For the centered version put $v=\|u-(1-h)\|_Q$. Then $v^2=2h-h^2-t$ and $2h\le 2t+2bv+v^2/2$. Completing $(4b-v)^2$ gives the stated bound. The unsquared mean loss would be costly in a small-correlation application.

CHECKED positive fit. Put $s=\|u-1\|_Q$, so $2h=t+s^2$ by orthogonality. Use
\[
(g-u)^2+(g^2-1)(u-1)-(u-1)^2=u(g-1)^2 .
\]
The right side has the required sign. Integrating gives $s^2\le t+bs$ since $\|u-E_Q u\|_Q\le s$. Use $2bs\le b^2+s^2$. For a nonnegative fit without orthogonality the same first inequality and the triangle inequality still give $\sqrt{2h}\le 2\sqrt t+b$.

## Limits

CHECKED. The energy is under $Q$, the Gram bound under $P$. Mixing these measures invalidates the estimate. A signed kernel is not the positive amplitude of its square. I did not audit the Reed–Muller weight enumeration, limits or formalization. The general inequalities are local derivations.

CHECKED reason for requiring a sign or a second moment. On three atoms take $Q=((1-\epsilon^4)/2,(1-\epsilon^4)/2,\epsilon^4)$, $P=(1-\epsilon,0,\epsilon)$, $0<\epsilon<1/2$. Let $V$ be spanned by $1$ and $w=(1,0,-(1-\epsilon-Q_1)/(\epsilon-\epsilon^4))$. Then $(E_P-E_Q)w=0$. Yet $t=O(\epsilon)$ by fitting $g_1 w$ on the first two atoms, while $h\to1-1/\sqrt2$. The rare atom makes $E_Pw^2$ diverge. Thus a mean-only theorem for arbitrary signed projections with the same residual is false.

## Tried on

- Yang–Mills (2026-12-28) — CHECKED scalar reduction, open for Wilson data. Use $P$ the opposite-slice law and $Q$ its product of marginals. A small Gram excess can replace direct calculation of the coarse probability law for a non-algebraic feature space. Test centered products of a winding sign and a neutral observable first. Reject if their Gram largest eigenvalue exceeds $3/2$ or the discarded energy is uncontrolled. See [worked budget](../coverage.md#finite-volume-test).
