---
name: Normalize a field-dependent Gram constraint by a formal square root
does: Solves an implicit perturbative matrix constraint while retaining an arbitrary undeformed frame and its row space.
use_when: Linearizing a deformed constraint at every order introduces spurious freedom along the undeformed solution set.
kind: algebraic
field: Supergravity and formal series
status: proved
checked: CHECKED by Codex for the real matrix formulation, recursion, second order and inverse normalization
source: https://arxiv.org/pdf/2612.41288#page=31 (Appendix E, (118)–(121), p. 31)
found: 2026-12-26
---

## Statement

**PROVED in the source for the compensating scalars. CHECKED here in a real basis.** Let $\eta$ be a nonsingular real symmetric $n\times n$ matrix and $c>0$. Work over $\mathbb R[[\lambda]]$. Fix an $r\times n$ frame $F$ with $F\eta F^\top=-c^{-1}I_r$. Let $D(\phi,\lambda)$ be a symmetric $r\times r$ series determined by the frame $\phi$ and fixed external data. Require that congruent frames modulo $\lambda^m$ yield congruent $D$ modulo $\lambda^m$ for every $m\ge1$.

Then the equation
$$\phi\eta\phi^\top=-c^{-1}(I-\lambda cD(\phi,\lambda))$$
has a unique solution with $\phi=SF$, $S=S^\top\equiv I\bmod\lambda$. It is obtained by iterating
$$\phi\longmapsto (I-\lambda cD(\phi,\lambda))^{1/2}F$$
from $F$. Conversely every solution of the Gram equation determines its own undeformed $F$ by the inverse square root. Thus the freedom of choosing this frame is retained exactly, and the row module is unchanged.

## Why it works

**CHECKED.** The extra factor of $\lambda$ gains one order of agreement per iteration. The binomial series is symmetric and squares correctly because it uses powers of a single matrix. The root with constant part $I$ is unique since the new unknown coefficient enters the square with coefficient two. Writing $D=D_0+\lambda D_1+\cdots$ along the iteration gives
$$S=I-\lambda cD_0/2-\lambda^2(cD_1/2+c^2D_0^2/8)+O(\lambda^3).$$
Multiplication by $S^{-1}$ on the left restores the original Gram matrix. In the source $r=6$, $c=\kappa^2$. Tangent corrections can be kept in $F$ instead of solving for them at each derivative order.

## Limits

A fixed constant term of $\phi$ alone leaves higher tangent terms undetermined. The argument gives no analytic convergence, handles no singular inverse powers of the expansion parameter, and requires any extra reality conditions to survive the square root. I did not check the component field-equation cancellations elsewhere in the paper.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. A formal change of frame supplies no nonperturbative bound on transfer powers. The proposed box estimate has no identified fixed-rank Gram constraint to normalize.
