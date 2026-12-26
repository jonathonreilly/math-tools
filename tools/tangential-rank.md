---
name: Image rigidity at a full-rank tangential limit
does: Force a degenerating holomorphic family into its limiting image using only tangential convergence and a total rank bound.
use_when: The limiting image lies in a fixed locus but derivatives in the degenerating parameter may blow up.
kind: rigidity
field: Complex analysis and Hodge theory
status: proved
checked: Codex verified the common inverse domain, rank argument and failure for slice rank.
source: [Manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Projective-Hodge-lines-and-ordinary-Iitaka-subadditivity-September-27-2026/paper.pdf) §3, local rank principle and nilpotent limit, applied in §4 [TeX lines 152–221](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Projective-Hodge-lines-and-ordinary-Iitaka-subadditivity-September-27-2026/build/sections/03-limits.tex#L152-L221)
found: 2026-12-22
---

## Statement

PROVED. Let $S=\{0<|u|<\epsilon,\ a<\arg u<b\}$ with $0<b-a<2\pi$, $B$ a polydisk, $M$ a complex manifold. Suppose $f:S\times B\to M$ is holomorphic, converges locally uniformly in $v\in B$ as $u\to0$ in $S$ to $f_0(v)$, and its **total** generic complex rank is at most $r$. If $\operatorname{rank} df_0(v_0)=r$, there are neighborhoods $v_0\in B'\Subset B_0\subset B$ and a shorter sector (same angles) with $f(S'\times B')\subset f_0(B_0)$, locally an embedded $r$-fold.

## Why it works

CHECKED. Cauchy estimates pass tangential minors to the limit, so straighten $f_0=(x,0)$ locally, $v=(x,y)$. Write $f=(x+E,G)$. On a closed $x$-ball of radius $R$ in a smaller chart, take $\|E\|<R/4,\|D_xE\|<1/2$. For $|w|<R/2$, $x\mapsto w-E$ contracts the ball into itself, uniformly in $u,y$. The unique solution is holomorphic in the interior. In these coordinates $f=(w,H)$, so any nonzero $u$- or $y$-derivative of $H$ increases rank. Hence $H$ depends only on $w$ and is zero by its limit. Rank zero follows directly from connectedness.

PROVED application. For nilpotent $N$, holomorphic $a(u,v)$ across zero and $z=\log u/(2\pi i)$, if $N^{\ell+1}a(0,v)=0$ and $N^\ell a(0,v)\ne0$ on a patch, divide $e^{zN}a(u,v)$ by $z^\ell$. Higher terms vanish since $|u||z|^k\to0$ for fixed $k$. The projective limit lies in $\mathbf P(\ker N)$. Escape from that space arbitrarily nearby forces strict rank loss there.

## Limits

CHECKED. $f(u,x)=(x,u)$ has slice and limiting rank one but escapes. Equality of ranks cannot be inferred from a count of parameters. The monodromy argument proving escape and the curvature-to-intersection comparison in §4 were not independently verified.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no use seen. Lattice size is discrete and an exact cutoff-independent rank bound for the full family is missing.
- Degenerations in the Hodge conjecture — ARGUED, untested. Try a limiting fixed locus only after certifying full rank and uniform convergence on a patch.
