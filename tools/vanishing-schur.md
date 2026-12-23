---
name: Schur weights from orders of vanishing
does: Converts compatible polynomial expansions on a bipartite graph into a support-restricted operator norm bound.
use_when: Neighbour changes are translations and you can impose missing monomials by dimension counting.
kind: decay-and-gaps
field: Algebraic graph theory
status: proved
checked: CHECKED by Codex from coefficient root counts through the Schur estimate, including the dimension budget. Graph construction not verified.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000037-dual-distance-not-sufficient/tex/expander.tex#L34-L85 (The graph expands, proposition c stated at lines 5–12).
found: 2026-12-22
---

## Statement

**PROVED** in note 37 for its constructed $Q$-regular graph with $n$ vertices per side, $Q=r^4$, $r\ge16$ a power of two. The neighbour average $M$ from right to left satisfies
\[
 \|Mf\|_2^2\le 5r^{-3}\|f\|_2^2\quad\text{if }|\operatorname{supp} f|\le n/Q.
\]
The norms use counting measure. The graph construction is a source claim here.

**CHECKED** reusable form. Let $G=(L,R,E)$ be finite bipartite, without isolated vertices. Fix $T\subset R$. On each edge $e$ put a nonzero formal series $F_e(x,y)$ over a field. Each coefficient of a fixed $y$ power is polynomial in $x$ and conversely. At each left vertex choose a reference edge. All incident series are its translates $x\mapsto x+t_e$ for distinct field elements $t_e$ (zero for the reference). Require the analogous rule on the right in $y$. These are coefficientwise translations, with no convergence assumption.

At each left reference the coefficients of $x^iy^j$ vanish for $i\ge a j$. At each right reference in $T$ they vanish for $j\ge b i$, where $a,b>0$. Then the incidence matrix $A$ counting edges satisfies
\[
 \|A f\|_2^2\le ab\,\|f\|_2^2\qquad(\operatorname{supp} f\subset T).
\]
A separate family of series may be used for each $T$.

## Why it works

**CHECKED.** Let $u_l$ be the least $y$ exponent at $l$ and $v_r$ the least $x$ exponent at $r$. The translations preserve these minima. The forbidden cones give $u_l>0$ and $v_r>0$ for $r\in T$. At $l$ the coefficient of $y^{u_l}$ has degree $<a u_l$. At the translation point of an incident edge to $r$ it has a zero of multiplicity at least $v_r$, since the translated series is divisible by $x^{v_r}$. Counting roots with multiplicity in both directions gives
\[
 \sum_{r\sim l} v_r<a u_l,\qquad
 \sum_{l\sim r}u_l<b v_r\quad(r\in T).
\]
Apply weighted Cauchy–Schwarz at $l$ with weights $v_r$ on $T$, then sum the second bound. This constructs the two Schur weights without knowing a singular vector.

**CHECKED** way to force the cones. Take a linear space of compatible edge families of dimension $m$, with no nonzero family vanishing identically on any edge. Suppose every monomial satisfies $i\le U+\nu_1 j$ and $j\le V+\nu_2 i$. For $a>\nu_1$, $b>\nu_2$, it suffices that
\[
 m>|L|\sum_{j=0}^{\lfloor U/(a-\nu_1)\rfloor}
     \#\big([aj,U+\nu_1j]\cap\mathbb Z\big)
 +|T|\sum_{i=0}^{\lfloor V/(b-\nu_2)\rfloor}
     \#\big([bi,V+\nu_2i]\cap\mathbb Z\big).
\]
These are upper bounds on the numbers of homogeneous conditions. On a connected graph, invertible translations propagate a zero, so injectivity of the family parametrization suffices.

**PROVED** source parameters are $\nu_1=r+1,\ \nu_2=Q(r+1)/r$, $a=2\nu_1,\ b=2\nu_2$, $U=QD+O(1), V=Q^2D+O(1)$ and $m=nQ^2D^2$ for large auxiliary $D$. **CHECKED** the two triangular sums together cost at most $m(1/\nu_1+Q/\nu_2)/2+O(D)=m/2+O(D)$ with the graph fixed. Division by $Q^2$ gives $4(1+1/r)^2r^{-3}\le5r^{-3}$. This check assumes the source's series family, including its translation law.

## Limits

**CHECKED.** Positivity of the weights on the restricted side matters. Repeated translation points cannot be counted twice. A general series cannot be translated by a nonzero constant. A restriction to small supports is serious. The averaging projection on each of two disjoint equal cliques of size $s$ has squared norm at most $k/s$ on vectors supported on at most $k$ vertices by Cauchy–Schwarz. Yet their difference of indicators is a mean-zero eigenvector of eigenvalue one. The same example works as a bipartite matrix with two constant diagonal blocks.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, worth testing only for a tail.** On a blocked transfer operator, isolate a rare bad-field set and seek two positive weights for the kernel restricted at one end. Test the weighted row and column estimates on the actual Wilson measure before looking for any polynomial model. If only small supports are controlled, the two-block example kills the full gap inference for either gauge group. Even a global operator bound needs a trace or multiplicity estimate for the pressure test. No compatible series or uniform Wilson bounds established.
- **Small-set expansion (2026-12-22) · ARGUED, untested.** For a regular graph, testing the bound on indicators controls the collision probability after one walk step. The challenge for the Small-Set Expansion problem is obtaining such certificates for general instances without a translation structure. No complexity conclusion follows.
