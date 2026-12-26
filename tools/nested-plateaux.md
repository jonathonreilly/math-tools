---
name: Flattening nested detectors without losing their pairings
does: Modify concentrating cylinder tests so that every finite signed sum has one Lipschitz bound.
use_when: Supports accumulate inside each other and disjointization would destroy the response.
kind: multiscale
field: Metric functional analysis
status: proved
checked: Codex checked the local-to-global constant, the order of scale choices and the first varying remainder estimate.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Bi-Lipschitz-Absorption-of-c0-Without-a-Linear-Copy-of-c0-September-26-2026/paper.pdf §5.1–5.2, local operations, §7.3–7.4, compatible supports and detector selection
found: 2026-12-26
---

## Statement

PROVED. Let B be convex in a real normed space, $F_i=u_i b_i$ with $u_i$ continuous, $b_i$ Lipschitz and $\mathrm{Lip}(F_i)\le L$. If all closed relative supports of $F_i$ are disjoint, every finite signed sum has Lipschitz constant ≤ L. Alternatively assume that $u_i=e_i$ on a relatively open $C_i$ containing $\operatorname{supp}_B u_k$ for every $k>i$, and $\sum |e_i|\mathrm{Lip}(b_i)<\infty$. Then every finite signed sum has Lipschitz constant at most
$$
 L+\sum_i |e_i|\mathrm{Lip}(b_i).
$$

## Why it works

CHECKED. Near any point take the last selected index whose **u**-support contains it. Later terms vanish locally, earlier ones cost only their plateau heights times the multiplier constants. In the disjoint case at most one term remains locally. Subdivide any straight segment by a Lebesgue number of this finite local cover. Lengths add exactly.

PROVED. To make plateaux on the sup-norm unit ball of a coordinate $c_0$, let u depend on finitely many coordinates I. At a grid center q and radius s set
$$
 Gu=u(q)+\chi(\|x_I-q\|_\infty/s)(u(x)-u(q)),\qquad R=G-I_{\rm op},
$$
where $\chi$ ramps from 0 at $1/2$ to 1 at 1, constant outside. Then $\|Ru\|_\infty\le s\mathrm{Lip}(u)$, $\mathrm{Lip}(Ru)\le3\mathrm{Lip}(u)$, $\mathrm{Lip}(Gu)\le4\mathrm{Lip}(u)$. Each enlarges projected support by at most s. R is confined to the s-ball. If supports concentrate coordinatewise at v, flatten at distance ≤ $s/8$ from its I-projection. The plateau contains the $3s/8$ cylinder about that projection. Choose s **after** fixing the molecule to keep at least half the pairing, then take later supports inside that cylinder. This needs pointwise convergence within one uniformly dual-bounded class and density of finite molecules.

For repeated labels expand varying $G=I_{\rm op}+R$ with parameters frozen. With at most h operations at nonincreasing scales, the first shrinking R at scale s applied to a fixed prefix p leaves amplitude ≤ $2^h s\,\mathrm{Lip}(p)$ and final support radius ≤ $(h+1)s$. Thin to summable plateau heights for uniformly Lipschitz multipliers.

## Limits

A strict unused scale budget permits one last flattening. A later large operation could destroy concentration. Nesting the supports of products alone need not give the needed nesting of the cylindrical factors. I did not check all escaping-tail cases.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) · Untested for nested exceptional sets in a common configuration chart. Check whether later exceptional supports lie inside earlier plateaux and whether plateau height times cutoff slope is summable. Without these, taking absolute gradients still pays for every scale. No probability bound follows.
