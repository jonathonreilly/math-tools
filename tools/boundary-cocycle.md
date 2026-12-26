---
name: Repair of uniform multiplication errors on a boundary
does: Replace a nearly multiplicative unitary family by a nearby exact measurable cocycle even for nonamenable groups.
use_when: One can pass to an auxiliary space with an equivariant mean and later descend by rigidity.
kind: construction
field: Operator algebras and measurable dynamics
status: proved
checked: Codex checked the quadratic cancellation and the simultaneous defect budget by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Universal-strong-Kadison-Kastler-stability-September-23-2026/paper.pdf §4, equivariant boundary means, measurable correction and diagonal comparison
found: 2026-12-22
---

## Statement

PROVED. For a countable group $G$ there is a standard probability space $D$ with nonsingular $G$ action and an equivariant averaging operator $m_t$ from bounded measurable fields on $G\times D$ to fields on $D$. Use the boundary of the walk with symmetric full-support step law. The required properties are unital contractivity, preservation of adjoints and algebra values, bimodularity over fields independent of $t$, and $m_t F(g^{-1}t,g^{-1}x)=(mF)(g^{-1}x)$. Given such an action and mean, let $A$ be a von Neumann algebra on a separable Hilbert space and $V_g$ measurable unitary fields in $A$. Write $\alpha_g f(x)=f(g^{-1}x)$. If
\[
 e=\sup_{g,h}\|V_g\alpha_g(V_h)-V_{gh}\|_\infty\le1/64,
\]
there are measurable unitary fields $W_g$ satisfying $W_g\alpha_g(W_h)=W_{gh}$ simultaneously almost everywhere and $\sup_g\|W_g-V_g\|_\infty\le2e$. Constant fields are allowed.

## Why it works

Set $H_g(t)=V_t\alpha_g(V_{g^{-1}t})^*$, $A_g=m_tH_g$. CHECKED. The middle unitaries cancel in $H_g(t)\alpha_g(H_h(g^{-1}t))=H_{gh}(t)$. Subtract the means inside both factors. Mixed terms vanish and each residual has norm at most $2e$, so the defect and $1-A_g^*A_g$ cost at most $4e^2$ each. The polar parts change the averages by at most $4e^2$ (invertibility follows from proximity to $V_g$). The next defect is at most $16e^2\le e/4$ and the movement at most $e+4e^2$. Sum geometrically.

PROVED extra step. For finite $A$ with faithful normal tracial state and separable trace space, if $\|W_g(x)W_g(y)^*-1\|\le r<1$ uniformly in $g$ almost everywhere on $D^2$, the least $L^2$-norm point of the closed convex hull over $g$ stays within $r$ of 1 in operator norm. Its polar part $a(x,y)$ lies within $2r$ and satisfies $a(x,y)=W_g(x)a(g^{-1}x,g^{-1}y)W_g(y)^*$. Translation permutes the generating set isometrically.

## Limits

No constant representation is produced without a descent argument. The boundary mean construction and final descent were not independently checked. Errors only on generators do not suffice.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no immediate use. A local small plaquette error can accumulate around long loops. Test the required supremum on repeated windings before invoking the correction.
