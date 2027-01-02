---
name: Two moment constraints by pairing boundary zeros
does: Force simultaneous zeros without choosing a continuous solution to the first constraint.
use_when: One boundary has a free reflection symmetry and the other has an outward moment.
kind: local-to-global
field: Geometric spectral theory
status: proved
checked: CHECKED the model endpoint, free action and parity argument by hand.
source: https://arxiv.org/pdf/2612.36262v1#page=20 PDF p. 20, Appendix on m−1 < p < m, last balancing lemma
found: 2026-12-28
---

## Statement

**PROVED, extracted degree argument.** Write $D=\overline B^d_1\times\overline B^d_r$ for Euclidean balls, $d\ge1$, $r>0$. Let $F=(P,Q):D\to\mathbb R^d\times\mathbb R^d$ be continuous. Require $b\cdot P(x,b)>0$ for $|b|=r$ and
$$ F(-x,R_x b)=(R_x P(x,b),R_x Q(x,b)),\qquad |x|=1,\quad R_x=I-2xx^\top.$$
Then $F$ vanishes somewhere in $D$. For a family of trial maps one can take $P=\int U\,d\mu$ and $Q=\int\varphi U\,d\mu$ when these maps satisfy the displayed hypotheses.

## Why it works

**CHECKED.** Homotope to $(b,x)$ by a straight segment. The first face stays outward and $R_x x=-x$ preserves the symmetry on the other. Assuming no initial zero, the boundary zeros lie away from the corners and endpoints. The action $(x,b,t)\mapsto(-x,R_xb,t)$ there is free and squares to the identity. Perturb the descended section of the rank-$2d$ quotient bundle transversely near its compact zero set (CITED transversality). Its lift has an even number of zeros on the $2d$-dimensional boundary cylinder. The endpoint degrees thus agree mod two, impossible since the coordinate swap has degree $(-1)^d$ and the initial map has degree zero.

## Limits

A boundary zero of the original map already suffices. An action with fixed points need not pair the crossings. The degree step supplies no energy bound. I did not verify the full ODE or rigidity argument.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · No use seen for an upper bound on a trace. Enforcing two orthogonality conditions can construct a trial state but cannot bound all excited states.
