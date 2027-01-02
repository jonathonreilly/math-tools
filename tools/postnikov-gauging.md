---
name: Successive magnetic constraints on a Postnikov tower
does: Realize a homotopy fibre by gauging one abelian charge at a time on the previously constrained fields.
use_when: A single homological projection forgets extension data or the next obstruction depends on a chosen trivialization.
kind: construction
field: Homotopy theory and mathematical physics
status: proved
checked: Codex checked the successive pullback squares and loop layers, assuming the one-charge realization
source: https://arxiv.org/pdf/2612.35616v1 §§4.3–4.4, Propositions 4.16 and 4.22, PDF pp. 48–51
found: 2026-12-26
---

## Statement

PROVED in flat mode with $B^d_\nabla U(1)$ target. Let $f:X\to Y$ be the map of shapes to a pointed connected $d$-truncated charge space, with $\pi_1Y$ abelian and all homotopy groups finitely generated. Write $Y_n=\tau_{\le n}Y$ and $X_n=X\times^h_{Y_n}*$, $X_0\simeq X$. Each $X_{n-1}$ canonically maps to $F_n=\operatorname{hofib}(Y_n\to Y_{n-1})\simeq K(\pi_nY,n)$. Gauging the full flat linear backgrounds of this one charge, in degrees $\ge d-n$ with resolved dual, gives $X_n$ with dual $K(\pi_nY,n-1)$. Finally $X_d=\operatorname{hofib}(f)$, with homotopy quotient by $\Omega Y$ equivalent to $X$.

## Why it works

CHECKED. A point of $X_{n-1}$ includes a trivialization of the projected charge. Pair that path with the image in $Y_n$ to get the required map to $F_n$. Pullback pasting gives $X_{n-1}\simeq X\times^h_{Y_n}F_n$, then $X_n\simeq X_{n-1}\times^h_{F_n}*$. PROVED in Proposition 4.16 via the one-nonzero-group Hurewicz test that the latter step is a magnetic gauging. Loop the Postnikov fibre sequences to recover the successive electric layers. The last map is the pullback of the path fibration.

## Limits

Multiplying independent constraints defined on $X$ would lose Postnikov invariants and possibly the fundamental-group action. Nonabelian $\pi_1$ fails the indicated first linear step. I did not rederive the stack-level comparison for each resolution.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Untested for a quotient-group sector audit. For $SO(3)$ first keep the obstruction to lifting and its trivialization before assigning the next class. Fail a proposed independent product model if changing the lift changes the later data. This does not control neutral dynamics.
