---
name: Reflected product estimates force a spectral lattice
does: Constrain two commuting flows by pairing spectral rectangles in both orders.
use_when: Bounded approximate eigenoperators obey a twisted multiplication law with a phase depending on their frequency.
kind: rigidity
field: Modular theory
status: proved
checked: Codex checked the reflection sign, normalization and lattice dichotomy by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Bounded-recovery-for-modular-spectral-averages-September-23-2026/Bounded-recovery-for-modular-spectral-averages-September-23-2026.pdf §§3–5, interval bound, joint pairing and rigidity theorem
found: 2026-12-22
---

## Statement

PROVED. Let $M$ be a von Neumann algebra with faithful normal state $\phi$ and $M_\phi=\mathbb C1$. In standard form let $\xi$ be its state vector, $D=\log\Delta_\phi$ and $U_t=e^{itD}$, implementing $\sigma_t^\phi$. Let $b_s$ be a continuous state-preserving automorphism group, $e^{isQ}a\xi=b_s(a)\xi$. Suppose for all real $s$, all uniformly bounded sequences $w_n\in M$ and all $a\in M$,
\[
 \|\phi w_n-e^s w_n\phi\|_{M_*}\to0
 \quad\Longrightarrow\quad w_na-b_s(a)w_n\to0\ \text{strongly},
\]
where $(\phi w)(x)=\phi(wx)$ and $(w\phi)(x)=\phi(xw)$. Then for any two points $(r,p),(q,l)$ in the joint support of $(D,Q)$ one has $rl+qp\in2\pi\mathbb Z$, and $b$ is trivial.

## Why it works

Use an ultralimit $m$ of normalized averages over $[-k,k]$, $k\to\infty$, with seminorm $\|F\|_{\rm av}^2=m_t\|F(t)\|^2$. For modular-bandlimited $a$ write $a\xi=\xi a^\flat$. [Bounded recovery](bounded-band-recovery.md) applied to $R(a^\flat)-L(b_s(a))$ forces its averaged action on bands shrinking to $s$ to vanish, by the predual implication. For $S=R(a^\flat)-cL(a)$ the mean of $U_t^*S^*SU_t$ commutes with all spectral cuts. A violated bound on an interval would persist in some arbitrarily small subinterval by orthogonal additivity, giving a violated point bound at a limit point.

Filter $x\xi,a\xi$ into small rectangles about the two points. Put $F=\sigma_t(x)a\xi$, $G=a\sigma_t(x)\xi$, $H=\|x\xi\|\|a\xi\|>0$. The interval estimate gives $\|F-e^{irl}G\|_{\rm av}=o(H)$. Swap the variables, reflect time and apply $U_t$. CHECKED. This gives $\|G-e^{iqp}F\|_{\rm av}=o(H)$ with unchanged phase since $U_t$ is linear. Ergodicity gives $\|F\|_{\rm av}=H$, so divide before shrinking rectangles.

Two independent points constrain the support to an invertible image of a lattice. A non-axis line gives a countable set already by self-pairing. Pure point modular spectrum is impossible for nontrivial $M$ here. A character average gives a bounded eigenoperator, whose two squared moduli are scalar, forcing frequency zero by the modular identity. Thus $D=0$ (then $M$ scalar) or $Q=0$.

## Limits

The mean must commute with reflection and the errors must be relative to $H$, which can vanish in the limit. The cited reductions to a self-bicentralizing factor were not checked.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. A physical spectral gap does not imply this exchange law. Test the law first at zero frequency on two noncommuting conserved observables. A failure there already prevents the argument.
