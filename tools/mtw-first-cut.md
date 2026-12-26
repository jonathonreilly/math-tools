---
name: Continuing the subgradient graph past a putative first cut
does: Turn transverse cost concavity into a global supporting inequality, including convex mixtures of minimizing logs.
use_when: Conjugacy and collisions at the cut locus prevent continuation of smooth local supports.
kind: local-to-global
field: Riemannian optimal transport
status: proved
checked: CHECKED by Codex by deriving the two incompatible singular rates and the cancellation for vanishing active weights.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Global-Support-and-Convex-Injectivity-Domains-under-Weak-MTW-September-25-2026/paper.pdf §§ 3–4, segment nonconjugacy, local injectivity and global supporting property
found: 2026-12-22
---

## Statement

PROVED. Let $M$ be a smooth compact connected boundaryless Riemannian manifold of dimension at least two, $c=d^2/2$, $G_x=\{v:d(x,\exp_xv)=|v|\}$, $I(x)=\{v:av\in G_x\text{ for some }a>1\}$. For each $x$ assume $A(v)=\operatorname{Hess}_{x'}c(x',\exp_x v)|_{x'=x}$ obeys weak MTW, meaning $A(v+s\eta)[\xi,\xi]$ is concave on every line interval in $I(x)$ for $\xi\perp\eta$. Then any finite convex hull contained in $G_x$ whose generators have nonsingular exponential differential consists of nonconjugate vectors.

For $u(x)=\max_y\{-c(x,y)-v(y)\}$ with continuous $v$, use the ordinary semiconvex subdifferential, equivalently the convex hull of all minimizing initial logs to active targets. If $p\in\partial u(x)$, then $p\in G_x$ and
$$
 u(x')\ge u(x)+c(x,\exp_xp)-c(x',\exp_xp).
$$
On the full graph of $\partial u$, $(x,p)\mapsto\exp_x(tp)$ is a homeomorphism onto $M$ for $0<t<1$, with $tp\in I(x)$. In particular the open injectivity domains are convex.

## Why it works

Shorten a minimizing segment $z+se$ radially by $r<1$. If $z$ is conjugate, transport a zero-end Jacobi field from it using parallel frames. Its index cost $P$ is smooth, nonnegative on the segment, and zero at $z$. Minimizing the index form over its multiples gives an upper Hessian bound $C-c/P$ in every direction pairing with the kernel. Transverse concavity and nonsingular endpoints force the kernel into $\mathbb Re$, hence $z\perp e$.

CHECKED. $P(r(z+se))=O(s^2+1-r)$ by a two-sided minimum and smoothness. But $B=I-A$ annihilates the radial vector, so $B[z,z]=s^2B[e,e]$ there. Convexity of $B[z,z]$ gives an upper bound $Cs$ for $s>0$. Thus $A[e,e]\ge1-C/s$, incompatible with $C-c/(2s^2)$ at $r=1-s^2$. Induct on the number of vertices.

At the first cut of the graph this rules out conjugacy. A collision direction must be perpendicular to the active differences of positive limiting weight. In the second-order comparison, sum with the **current** weights before passing to the limit. The linear term $\sum m_i(a_i-p)$ is exactly zero even for disappearing slots. Shortening active rays to a time strictly between $t$ and one gives strict quadratic slack. A locally injective compact projection homotopic to the short-time homeomorphism has one sheet. Capturing all minimizing logs rules out a second branch.

## Limits

The convex hull in the first assertion must already be minimizing. The projection statement excludes time one. I did not independently derive the uniform divided-action slack, the short-time graph theorem or the alternative degree proof.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. Even convexity for a product group with its geometric cost would be independent of the Wilson density. The same inference on a flat abelian torus would leave the gap undecided.
