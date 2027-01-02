---
name: A three-trace purity threshold with paired symmetry sectors
does: Exclude loss of purity along a continuous path by crediting weight in sectors that cannot hold a simple eigenvalue.
use_when: Ordinary and symmetry-inserted traces are available at a single scale and a high-purity endpoint is known.
kind: decay-and-gaps
field: Spectral theory and lattice gauge theory
status: conditional
checked: Codex · finite moment, tail and sector inequalities and budget in Lean 4.37.1. Sharp real constant and examples by hand.
source: https://hexagonmath.org/2612.09404v1 §3 for the moment-to-rank idea only. Independent derivation here, building on the library entries dyadic-trace-ratio-openai-1225-a and half-shift-purity
found: 2026-12-29
---

## Statement

CHECKED · This conditional test is a local derivation. It is absent from the paper. Its starting point is the use of three moments to constrain multiplicity in §3, combined with the library's three-trace ratio. Fix a positive integer $t$. Along a parameter interval let $T$ be nonzero bounded positive semidefinite self-adjoint, with $T^t$ trace class. Write $Z_j=\operatorname{Tr}T^{jt}$ for $j=1,2,3$ and
$$P=T^t/Z_1,\quad q=Z_2/Z_1^2,\quad R=Z_1Z_3/Z_2^2-1.$$
Assume $q$ continuous and initially $q>2/3$. At each parameter take an orthogonal projection $\Pi$ commuting with $T$ whose range contains every simple positive eigenline. Set $m=1-\operatorname{Tr}(\Pi P)$. A sufficient test throughout the interval is
$$\boxed{\quad R-\frac m4<\frac18.\quad}$$
Then throughout the interval $q>2/3$, the top eigenvalue $\lambda_0$ is simple and
$$\sum_{i>0}(\lambda_i/\lambda_0)^t\le 27/100,\qquad
2\log\operatorname{Tr}T^D-\log\operatorname{Tr}T^{2D}\le 2(27/100)^7\quad(D\ge7t).$$
Include multiplicities. Only the initial high purity and the inequalities along this parameter path are needed. There is no limiting-time premise. The coefficient $1/4$ can even be increased to $3\sqrt2/16$ by the hand refinement below.

**Choosing the projection.** For finite abelian spatial translations $\Lambda$, suppose $T$ commutes with their unitary representation $U$ and with a unitary inversion conjugating $U_x$ to $U_{-x}$. Use
$$\Pi=|\Lambda|^{-1}\sum_{x\in\Lambda} U_{2x}.$$
A simple eigenline carries a character equal to its inverse, hence every doubled shift acts trivially there. The average projects onto all such characters, including possible momentum $\pi$ components. This averages translations by twice a displacement, a different subgroup from translations by half a period. With only a real symmetric kernel and real translations, complex conjugation likewise pairs nonreal characters.

## Why it works

CHECKED · At a first crossing order the weights of $P$ as $a\ge b\ge\cdots$, set $s=1-a$ and write $e_3$ for the sum of products over unordered triples of distinct indices. The probability that three independent indices are all distinct gives
$$6e_3=1-3q+2\operatorname{Tr}P^3,\qquad R=\tfrac18+\tfrac{27}4 e_3\quad(q=2/3).$$
The top is simple since $a\ge q$. Also $a^2\le q$ gives $a\le9/11$. Thus $as\ge18/121>4/27$ since $2/3\le a\le9/11$. Triples containing the top alone give
$$e_3\ge \tfrac a2(s^2-\sum_{i>0}p_i^2)\ge \tfrac{as}2(s-b).$$
If $b$ is repeated then $s-b\ge s/2\ge m/2$. If simple, both leading lines lie in $\Pi$, so $s-b\ge m$. Thus $27 e_3\ge m$. This contradicts the test. All sums extend to countable spectra by nonnegative summation.

Above the crossing, $q\le a^2+(1-a)^2$ and $a\ge q$ give $s/a\le2-\sqrt3<27/100$. Raise the full tail to the seventh power to bound the sum of seventh powers. Retain the leading term in the doubled trace and use $\log(1+u)\le u$.

**CHECKED · Sharp credit at the crossing, by hand.** Set $a_*=(1+\sqrt2)/3$ and $s_*=1-a_*$. If $a\le a_*$, then $as\ge a_*s_*=\sqrt2/9$. Hence $e_3\ge asm/4\ge\sqrt2\,m/36$. If $a\ge a_*$, use the exact tail square sum $q-a^2$. This gives
$e_3\ge \tfrac a2\big((1-a)^2+a^2-2/3\big)\ge a_*s_*^2/4\ge\sqrt2\,m/36.$
The bracket is increasing in this range and equals $s_*^2/2$ at the left endpoint. Thus $R\ge1/8+(3\sqrt2/16)m$. Equality occurs for weights $(a_*,s_*/2,s_*/2)$ with only the first line in the projector. They occur for a three-site translation-invariant positive matrix as in the example below. This proves optimality of the *pointwise linear lower bound at this crossing*. It does not optimize the choice of crossing or of path.

**CHECKED · Verification scope.** [Lean source](../work/2026-12-27/b11/Crossing.lean) and kernel log cover the finite moment identities, rational tail and $1/4$ sector inequality from the listed scalar hypotheses, and budget arithmetic. The sector lemma assumes $m\le s$ and either $2b\le s$ or $m\le s-b$. It proves $1+2m\le18\operatorname{Tr}P^3-8$ at the crossing, which is the cleared inequality $8R\ge1+2m$. The projection, continuity, passage to infinite spectra, logarithms, optimal coefficient and examples are hand arguments.

## Limits

CHECKED · A spectrum proportional to $(1,2-\sqrt3)$ with both modes invariant attains $q=2/3$, $m=0$ and $R=1/8$. A repeated top alone gives $R=0$. This explains the initial condition and strict inequality.

For a genuine extra pass take the positive circulant matrix $P=(J/3+r(I-J/3))/(1+2r)$ on three sites, $J$ all ones, $0\le r\le1/10$, $t=1$, with cyclic shifts and reflection. Then $m=2r/(1+2r)$ and $R=2r(1-r)^2/(1+2r^2)^2$. At $r=1/10$ the ratio is $45/289>1/8$. Yet along the whole path
$$R-m/4\le (19/12)r-(19/5)r^2\le361/3000<1/8.$$
Here $(1-r)^2\le1-19r/10$, $m/4\ge5r/12$, and the quadratic increases on this interval. This distinguishes the sector test from the same path test with zero credit. It does not imply superiority over a test using other times.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) Open, worth trying. For each of the four successive rectangular doublings at one target coupling take $t=\lfloor D/7\rfloor$ for $D\ge7$ and keep the other three lengths fixed during the test. Use ordinary positive transfers and spatial symmetries on the same Hilbert space. A path from zero coupling starts with rank one. At the target write each directional drop as twice the old log partition function minus the new one. Telescoping uses weights $8,4,2,1$, giving at most $30(27/100)^7<1/100$. This requires the bounds on one fixed physical scale on the chosen family. The path is auxiliary and can be replaced by any certified continuous one preserving the hypotheses.

- ARGUED · First rejection test. On a single rectangle, a rigorous lower bound on $R$ and upper bound on $m$ with $8R-2m\ge1$ kills that path. For positive symmetric kernels $F=T^{t/2}$ and $G=T^{3t/2}$ at even $t$, if $F>0$ almost everywhere, the endpoint laws $F^2/Z_1$ and $FG/Z_2$ (pointwise products) have chi-square divergence of the second from the first equal to $R$. A single observable gives a lower bound by its squared mean shift divided by its positive variance under the first law. Indeed the integral of the squared second density divided by the first is $Z_1Z_3/Z_2^2$. The projected mass requires shifted traces. No Wilson-specific upper estimate, separation from weak U(1), or continuum transport is proved.
