---
name: Positive linearization of a noncommutative embedding
does: Pass a lower norm bound on a linear embedding to the positive cone at half the exponent.
use_when: A right-unitary orbit preserves the input square and the target has both row and column square functions.
kind: comparison
field: Noncommutative functional analysis
status: proved
checked: Codex checked the balanced Haar identity and why the lower bound survives weak limits.
source: Hexagon 2612.05920v2 [Proposition 2.1 and (2.3)–(2.4), pp. 3–5](https://hexagonmath.org/pdf/2612.05920v2#page=3)
found: 2026-12-22
---

## Statement

PROVED. Let $2<p<\infty$ and let $M,N$ be von Neumann algebras with faithful normal semifinite traces. Assume $M$ has increasing finite-dimensional star subalgebras with finite-trace units and union dense in both $L_p(M)$ and $L_{p/2}(M)$. Given bounded complex linear $T:L_p(M)\to L_p(N)$ with $\|Tx\|_p\ge c\|x\|_p$, $c>0$, there exists a bounded positive linear $\Phi:L_{p/2}(M)\to L_{p/2}(N)$ with
$$c^2 B_p^{-2}\|a\|_{p/2}\le\|\Phi(a)\|_{p/2}\le2\|T\|^2\|a\|_{p/2}\qquad(a\ge0).$$
Here $B_p$ is the CITED noncommutative Khintchine upper constant bounding the $p$th mean norm of a Rademacher sum by the larger row or column square-function norm.

## Why it works

Set $H(x)=Tx(Tx)^*+(Tx)^*Tx$. Work in the closed convex hull of $H(x)$ with $xx^*=a$. For a finite convex combination take $z=\sum\epsilon_i\sqrt{\lambda_i}x_i$. Then $\mathbb Ezz^*=a$. Khintchine on $Tz$ bounds $c^2\|a\|_{p/2}$ by $B_p^2$ times the norm of that combination since it dominates both squares.

CHECKED. On a finite algebra with unit $e$, polarize $H$ as $V(x,y)$ linear in $x$ after averaging $H(xu)$ over Haar unitaries $u$. Invariance gives $V(xv,y)=V(x,yv^*)$ for unitaries and hence by linearity for every $v$. Thus $\Phi_n(a)=V(a,e)$ is linear with $\Phi_n(xx^*)=V(x,x)$. Reflexivity and a diagonal subsequence give a weak limit. The entire convex hull is weakly closed after norm closure, so the lower bound survives. Weak lower semicontinuity alone would point the wrong way. Approximate square roots in $L_p$ to extend.

## Limits

The lower estimate only holds on the positive cone. Reflexivity at half exponent fails at the endpoint. I did not check all nonembedding cases of §4.

## Tried on

- **Yang–Mills (2026-12-22)** ARGUED, untested. For block maps preserving a lower $L_p$ bound on every lift of a positive density, test the two square functions before taking a cutoff limit. A conditional expectation with a nonzero kernel fails the embedding hypothesis already in finite dimension.
