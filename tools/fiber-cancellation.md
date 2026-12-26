---
name: Oscillatory cancellation at fixed endpoints
does: Convert a derivative small-ball estimate on paths with identical endpoints into decay against rough test functions.
use_when: Changing the path changes the phase while the terminal observable stays fixed.
kind: decay-and-gaps
field: Smooth dynamics
status: proved
checked: CHECKED by Codex by tracking both root losses and the integration by parts threshold.
source: https://arxiv.org/pdf/2612.40993v1 — §6, Lemma 6.5, (241)–(248)
found: 2026-12-26
---

## Statement

PROVED, in a version absorbing measure-preserving translations into the phase. Let $A,B$ be nonnegative self-adjoint contractions on $L^2(m)$ and contractions on $L^\infty(m)$ on a compact boundaryless smooth probability manifold. Write $L=2+|b|$. Suppose $ABAB$ is a remainder of norm $O(L^{-a})$ from $L^\infty$ to $L^1$, $a>0$, plus a bounded number of terms of the form
$$\int_E \omega(x,e)f(Y_e(x))\int_{I_e}e^{ib\beta_e(x,t)}q(e,t)\,dt\,d\lambda(e).$$
All data are measurable, the outer measure has uniformly bounded mass, interval lengths are $O(\log L)$, amplitudes are bounded and the terms are well defined on equivalence classes. Neither $\omega$ nor $Y_e$ depends on $t$. Let $Q$ generate a smooth measure-preserving flow with continuous first two directional derivatives of the real phases along orbits and $|Q^2\beta|\lesssim1$. For every $e$ and measurable real $h(x)$ require
$$
\int_{I_e}m\{|Q\beta_e(x,t)-h(x)|\le 2L^{-\nu}\}\,dt\lesssim L^{-\eta},
\quad 0<\nu<1/2,\quad\eta>0 .
$$
All bounds are uniform. Then $\|AB\|_{\infty\to2}=O(L^{-\rho})$ for $0<\rho<\min(a/4,\eta/8,(1-2\nu)/8)$.

## Why it works

Remove the bounded terminal observable before squaring the inner integral. Write the phase difference at $t,t'$ as $\Delta$. Apply the hypothesis with $h=Q\beta(\cdot,t')$. A smooth cutoff near zero costs $O(L^{-\eta}\log L)$. Elsewhere integrate by parts along $Q$. Differentiating the cutoff divided by $Q\Delta$ costs $O(L^{2\nu})$, giving $O(L^{-1+2\nu}\log^2 L)$ after integration. Take a square root for the fourfold operator.

CHECKED. For $\|f\|_\infty\le1$, positivity gives $\|ABf\|_2^2\le\langle f,BABf\rangle\le\|BABf\|_2$. Its square is at most $\langle Bf,ABABf\rangle\le\|ABABf\|_1$ since $B^2\le B$. This costs the fourth root.

## Limits

The sublevel test at zero alone misses almost constant nonzero derivatives. A translated phase needs its derivative bounds for the transported vector field. The paper's geometric verification case by case was not checked.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, no direct transfer. The positive Euclidean Boltzmann weight supplies no high oscillatory parameter. A representation expansion must first identify a fixed-endpoint phase, then pass the sublevel test even for derivatives compared with another path. Constant phases in the trivial representation fail immediately.
