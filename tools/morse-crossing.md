---
name: Excluding degeneracy by a two-sided Morse index crossing
does: Upgrade uniqueness of a perturbed critical point to nonsingularity of its unperturbed Hessian.
use_when: A poorly differentiable moving constraint disappears from the second variation in adapted coordinates.
kind: rigidity
field: Anti-de Sitter geometry and variational methods
status: proved
checked: CHECKED by Codex on the interleaving maps, crossing sign and quadratic Schur error
source: https://hexagonmath.org/2612.07453v1 §§5 and 7, crossing proposition and both Morse index lemmas
found: 2026-12-28
---

## Statement

PROVED by combining the two index lemmas. Let $D$ be a closed ball in an open subset of $\mathbb R^d$. Let $f_s$ be smooth there, continuous in local $C^2$ for $|s|\le s_0$, $s_0>0$, with exactly one critical point $z_s$ in $D$ and $z_0$ interior. Put $Q_s=D^2 f_s(z_s)$, $N=\ker Q_0$. Assume $\|Q_s-Q_0\|\le C|s|$ and, for some fixed sign $\epsilon$ and $\kappa>0$,
\[
 \epsilon\, v^T Q_s v/s\ge\kappa\|v\|^2
 \qquad(v\in N,\ 0<|s|\le s_0).
\]
Then $N=0$.

## Why it works

Split off $N^\perp$. Its inertia is stable and the correction to the kernel block in the Schur complement is $O(s^2)$. Thus small nonzero parameters have nonsingular Hessians with opposite-side indices differing by $\dim N$.

For the topological constraint normalize $f_0(z_0)=0$ and splice each function to $f_0$ outside a small interior neighborhood, keeping the gradient nonzero on the intervening annulus. Use sublevels $F_s\le t\chi$ with $\chi=1$ on the modification and zero near the boundary. Above and below all critical values the gradient flow identifies nearby levels. Interleave pairs of levels $\pm b$ for parameters $s,s',s,s'$ with successive shifts $b/8$ using uniform closeness below $b/8$ and critical values within $b/4$ of zero. Both two-step maps on relative homology are isomorphisms. Hence the middle one is an isomorphism. A single Morse cell gives equal indices, excluding the jump.

For earthquake graphs the difference of local generating functions plays this role. Vary one bending measure by scaling. In shear coordinates the other first-order length contribution is linear, leaving a definite length Hessian.

## Limits

CITED uniqueness for prescribed bending data and classical Morse theory. CHECKED the finite-dimensional implication. I did not audit the lamination variation or the global properness argument. Uniqueness just at zero allows $x^4$. Even with the full test no uniform lower bound on nonzero eigenvalues follows.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, no direct use. Gauge directions must first be removed. The sequence $f_j(x)=x^2/j$ already shows why proving invertibility separately on each lattice gives no physical spectral scale.
