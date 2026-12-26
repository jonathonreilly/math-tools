---
name: Recovering metric medians from a lifted volume deficit
does: Turns almost full simplex coverage on a one-dimensional lift into an exact common point on three metric intervals.
use_when: A sharp volume inequality survives adjoining a segment and its deficit controls missing product volume.
kind: rigidity
field: Convex geometry
status: proved
checked: Codex checked the limiting mass, support-function inequality and all three triangle equalities by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-symmetric-Mahler-conjecture-and-its-equality-cases-September-22-2026/paper.pdf §§7–8 and §3, endpoint scaling
found: 2026-12-26
---

## Statement

**PROVED.** Let $K=-K$ be a convex body in $\mathbb R^n$, $n\ge1$, with $|K||K^\circ|=4^n/n!$. In the norm with unit ball $Q=K^\circ$ every triple has a point $m$ with $\|x-m\|+\|m-y\|=\|x-y\|$ for each pair in the triple.

The transferable intermediate hypothesis suffices in place of volume equality. Put $C=Q\times[-1,1]$, $B=C^\circ$, and let $h$ be positive and even inside $[-1,1]$ with $h(1-\delta t)/h(1-\delta)\to t$ locally uniformly for $t>0$. For each $X\in\operatorname{int}B$ and $\xi\ne0$ require a positive combination of $(b,\pm1)$, $b\in Q$, representing $\xi$, with total weight its $C$-gauge and minimizing the weighted sum of $h(c\cdot X)$ among all positive representations by $c\in C$.

## Why it works

For the [lens](lens-packing.md), $h(1-\eta)=(2/\pi)\eta\log(1/\eta)+O(\eta)$ by integrating its slope. Lifting gives $|B|=2|K|/(n+1)$ and $|C|=2|Q|$. Approximate $Q$ from inside by symmetric polytopes and use their products with the segment. Integrated missing volume tends to zero. In each product neighbourhood of $(X,\xi/p_C(\xi))$ take interior balls, then an approximation with deficit less than their product volume. It has a feasible simplex meeting the neighbourhood. Pass to a subsequence of rows, weights and tight witnesses. Concavity extends the witness inequalities to the whole approximating polar, bounding the witnesses by $h(0)$ times its polar body. Limit weights sum to one by the boundary gauge. Pairing with the common witness proves optimality after rescaling.

Translate the triple to $0,x,y$ and omit repetitions. Write $p_1=\|x\|,p_2=\|y\|,p=\|x-y\|,a=p_1-p_2,s=p_1+p_2$. At $X=(\delta u,1-\delta)$, $u\in\operatorname{int}K$, represent $(x-y,a)$. The two signed groups have masses $A_\pm=(p\pm a)/2$ and vector sums $r_\pm$ in $A_\pm Q$ with $r_++r_-=x-y$. Let $D$ be the compact convex set of all such differences $r_+-r_-$. Compare to $p_1(x/p_1,1)+p_2(-y/p_2,-1)$. Dividing by $h(1-\delta)$ and passing to the limit gives $p-h_D(u)\le s-(x+y)\cdot u$ with $h_D$ the support function. Thus $x+y\in D+(s-p)Q$. Choose the corresponding pair. Then $m=x-r_+=y+r_-$ has distances at most $(s-p)/2,A_+,A_-$ to the triple. Each pair of upper bounds sums to its distance, forcing equality.

## Limits

The witness can depend on $X,\xi$. Uniform endpoint scaling is used for each fixed interior $u$. This argument has no quantitative stability rate. Hansen–Lima classification via the three-ball property is **CITED**, not checked here.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED.** No application seen. The lift requires exact extremality and a norm median.
- Quantitative Mahler stability (2026-12-26) — **ARGUED, untested.** Compare the available deficit with the volume of both neighbourhoods before taking the apex limit. An error comparable to $h(1-\delta)$ defeats that normalization.

