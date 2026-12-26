---
name: Sampling and pairing uncovered diameter chords
does: Turns a patch selection probability into a deterministic strict diameter cover with a repair bound.
use_when: A random direction can certify either endpoint of a whole patch, but sampling leaves exceptions.
kind: bound
field: Discrete geometry
status: proved
checked: CHECKED by Codex by rederiving the cap packing, centering and variance bound.
source: https://hexagonmath.org/2612.08201v2, Section Sampling directions at both ends of a chord, Selection and repair proposition
found: 2026-12-26
---

## Statement

PROVED. Let $X\subset\mathbb R^d$, $d\ge2$, be compact of diameter one, $T=\{x-y:x,y\in X,\|x-y\|=1\}$. For $0<r<1/4$, $\theta=\arcsin r$, consider any nonempty patch of $T$ in a closed cap of radius $\theta$. Suppose with probability at least $P$ a uniform direction $w$ selects all first endpoints or all second endpoints of that patch. It selects $x$ if $w\cdot(x-z)>0$ for every unit-distance neighbor $z$ in $X$.

For $N$ independent samples put $C$ equal to normalized area of two opposite caps of radius $\theta$, $B=\lfloor(1-P)^N/C\rfloor$. There is a cover by $N+1+B$ sets of diameter strictly below one. With $a=(1-4r)^2$, $\delta=(1-a)^2/(4a)$, if $d\delta<1$, replace $B$ by $\min\{B,\lfloor(B+D)/2\rfloor\}$, $D=\lfloor(d+1)/(2(1-d\delta))\rfloor$.

## Why it works

CHECKED for chords $u=x-y,v=x'-y'$, both cross distances are at most one, hence $(x-x')\cdot(y-y')\le0$. Thus the endpoint maps are well defined and 1-Lipschitz. Some sample leaves bad cap centers of area at most $(1-P)^N$. Pack directions outside open good caps maximally at angles greater than $2\theta$ modulo sign. Their disjoint opposite $\theta$-caps lie among bad centers, so at most $B$ remain. The doubled caps cover the residue. Two listed chords with endpoints closer than $1-4r$ share one repair piece since endpoint deviations are at most $2r$.

For the $\ell$ endpoints left unpaired, squared distances off the diagonal lie in $[a,1]$ with mean $\mu$. Center the distance matrix on both sides and negate. It has rank at most $d$, trace $\mu(\ell-1)$, squared Frobenius norm at most $(\ell-1)(\mu^2+\ell(1-\mu)(\mu-a))$ by subtracting the constant off-diagonal mean. Trace Cauchy gives $\ell-1\le d(1+\ell\delta)$ since the maximal variance ratio occurs at $2a/(1+a)$.

## Limits

Enlarge the finite repair caps slightly while preserving strictness. Cover remaining directions by finitely many good caps and group their selected closed sides by sample. Each group is compact with no unit pair. Enlarge these pieces slightly before taking the compact leftover, which costs one last piece. A uniform patch probability is essential. I did not verify the paper’s numerical probability table.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no evident transfer. A bad-set estimate for a random gauge direction would need a compact space of witnesses and an affordable packing number as the mesh shrinks.
- Borsuk’s partition problem (2026-12-26) — ARGUED try higher-order grouping of the residue. A large nearly equidistant family defeats cheap grouping. Open.
