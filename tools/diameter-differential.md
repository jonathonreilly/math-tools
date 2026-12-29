---
name: Uniqueness of a projected diameter by differentiation
does: At a smooth subspace of the squared-diameter function recover a unique maximizing pair from a rank-one derivative when the diameter drops.
use_when: The longest projected chords all come from a fixed-length set with recoverable endpoints.
kind: rigidity
field: Discrete geometry
status: proved
checked: CHECKED (Codex) by the graph-chart derivative and the multiplicity dimension count. The exceptional projections and imported colouring theorems were not checked.
source: https://github.com/sashakolpakov/borsuk-parity/blob/3c6dd4a6614b648a68c128bfd41718471d8cee84/paper/projections.pdf pp. 7–8, Thm 2, with conventions on pp. 1–2
found: 2026-12-28
---

## Statement

PROVED. In the traceless real symmetric matrices of order $n\ge3$ with Frobenius metric take $C=\{qq^\top-I/n:\|q\|=1\}$. For almost every proper nonzero subspace $W$ for which $\operatorname{diam}(\pi_W C)<\sqrt2$, the projected diameter pair is unique up to exchange, hence two smaller-diameter parts suffice. For codimension $n-1\le c<n(n+1)/2-1$, the paper gives at most $\max(2,2n-1-c)$ parts almost everywhere, including preserved diameter.

## Why it works

CHECKED. Every nonzero difference has eigenvalues $\pm a$, $0<a\le1$, and zeros. Dividing by $a$ gives another difference. Thus a maximizer $Z$ has $a=1$. Squared projected diameter is locally Lipschitz as a maximum over a compact family. At differentiability points all maximizers give the same differential. For a graph perturbation $B:W\to W^\perp$ that is $2\langle B\pi_WZ,\pi_{W^\perp}Z\rangle$. Both factors have fixed positive norms, so the tensor determines them up to simultaneous sign. The extreme eigenlines recover the endpoints. Each closed half cut by their perpendicular bisector misses one endpoint and is compact.

PROVED second step. With $a=n-1$, a ray and $k$ orthogonal-to-it neighbors cost $a+k(a-1)-kc$ parameters if the differences are independent. A minimal dependence equates two positive sums of projectors spanning the same $t$-plane. Each side needs at least $t$ rays. Counting that plane and $2t-1$ independent differences gives excess dimension $a+t(a-t)+(2t-1)(t-1-c)\le1-t<0$. CITED Sard and a diameter-graph partition theorem charging $k+1$ plus the stratum dimension finish.

## Limits

CHECKED. At full diameter the second tensor factor vanishes. The generic argument cannot handle every projection. The order-four all-projections argument uses additional fibre geometry.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no direct use. Uniqueness of an extremal projected pair gives no uniform integrated transfer bound.
- Borsuk’s problem in low dimensions (2026-12-28) — ARGUED use the derivative to eliminate generic projections as counterexamples. Test first for a preserved chord.
