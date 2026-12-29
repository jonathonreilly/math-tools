---
name: Recovering a divided coordinate without inverting the parameter
does: Straighten an exponential shift by a high parameter power with a finite inverse that is regular on the exceptional fibre.
use_when: The desired new coordinate is a difference divided by a power of a nonunit and the equation is linear only after reduction.
kind: construction
field: Affine algebraic geometry
status: proved
checked: Codex checked the paper’s cubic certificate and derived the finite divided-difference formula for arbitrary powers.
source: https://github.com/openai/math/blob/25d68c071b/preprints/An-explicit-failure-of-complex-affine-space-cancellation-September-23-2026/paper.pdf §2, explicit stabilization and https://github.com/openai/math/blob/25d68c071b/preprints/A-stable-coordinate-that-is-not-a-coordinate-in-four-variables-October-5-2026/stable-coordinate-four-variables.pdf §2, stabilization after adjoining one coordinate
found: 2026-12-26
---

## Statement

**PROVED special case, CHECKED general formula.** Let $B$ be a domain, $0\ne p\in B$, $k\ge1$ and $H(L)=L+pF(L)$ with $F\in B[L]$. Then
\[
 T=B[L,w]/(H(L)+p^kw)=B[E].
\]
Take $s_0=0$, $s_{i+1}=-pF(s_i)$, $s=s_k$ and $c=H(s)/p^k\in B$. Compute
\[
 a=(F(L)-F(s))/(L-s),\quad V=\sum_{j=0}^{k-1}(-pa)^j,\qquad
 E=(-a)^k(L-s)-V(c+w).
\]
The divided difference is a polynomial. If a polynomial automorphism of the ambient ring with one extra variable carries the original equation to $H+p^kw$, transport the generator and the coefficients back by its inverse. A known residual-coordinate theorem already supplies existence. The formula gives both substitutions on the special fibre.

## Why it works

**CHECKED.** Each successive difference of the iteration gains a factor $p$, so $H(s)$ is divisible by $p^k$. Multiply $(L-s)(1+pa)=-p^k(c+w)$ by $V$. The surviving last term gives $p^k E=L-s$. In $T$, $p$ is a nonzerodivisor since the defining equation reduces to the monic $L$ modulo $p$. Hence $w=-H(s+p^k E)/p^k$, polynomial by the root condition. After inverting $p$, $E$ is affine linear in the free variable $L$, so it is transcendental.

**PROVED.** In 047 take $x_0=s_1^2+u^3$ (here $s_1$ denotes an ambient variable), $x=x_0+p^2 F_1$, $y=s_1+x(x-u^3)$, $z=s_1x+p^2J$. The equation is $H=x^2F_1-(1+2s_1x)J-p^2J^2-pu$. Holding $x,y,z,p$ fixed in the localization, $-p^2\partial_u$ sends $(s_1,F_1,J)$ to $(-3p^2xu^2,(6s_1x+3)u^2,3x^2u^2)$. It restricts to a locally nilpotent derivation sending $H$ to $p^3$. Exponentiate with parameter $w$. Take
\[
 L=x_0^2F_1-(1+2s_1x_0)J,\quad
 M=(1-2s_1x_0)F_1+4s_1^2J
\]
of determinant one. Over $B=\mathbb C[p,s_1,u,M]$, $H=L-pu+p^2 Q(L)+p^4F_1^3$ where $Q=2x_0 F_1^2-2s_1 F_1 J-J^2$. The shorter root $s=pu-p^2Q(0)$ works at $k=3$. With $Q_1=(Q-Q(0))/L$, $h=u-pQ-p^3 F_1^3-p^2w$, the paper's generator is $-w-p F_1^3-Q_1 h$.

## Limits

A change only on the localization gives no section over $p=0$. The exponential shift must extend over the original ring. This argument gives coordinates after stabilization and supplies no obstruction before it. **CITED.** I did not verify the general residual-coordinate criteria cited in 047.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, no direct use.** The polynomial certificate removes an apparent pole by exact divisibility. Small numerical residuals do not supply that condition.
- Complex affine-space cancellation in dimension three (2026-12-26) — **ARGUED, open.** Test whether a proposed four-variable equation has a derivation moving it by a fixed power while preserving the parameter. This would certify only its cylinder.
