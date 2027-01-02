---
name: Dense traces force large external intersections
does: Bounds a transversal number from a local common-point rule and concentration on a finite core.
use_when: A common omission can be reused to raise the excess of four edges even if their outside overlaps are uncontrolled.
kind: bound
field: Extremal set theory
status: proved
checked: CHECKED by Codex — four-edge excess, omission propagation and the final numerical substitution
source: https://github.com/Javilop/erdos-616-local-transversals/blob/07da9a8fb6502ae5384d63bab404ec592ed3eb09/paper.pdf §§1–3 Lemma 3 and Theorem 2 pp. 1–3
found: 2026-12-26
---

## Statement

PROVED. Let $\mathcal F$ be an $r$-uniform family, integer $r\ge3$, in which every nonempty subfamily with union of size at most $3r-3$ has nonempty intersection. Let $t\ge1$ be integral and suppose no $t$ vertices meet every edge. If a finite $K$ has $3\min_E|E\cap K|-|K|\ge3t+2$, then $3r\ge16t$.

## Why it works

A finite witness suffices. Branch on a point of an edge, successively choosing an edge avoiding the branch through depth $t$. For any $j$ edges with empty intersection the sum of sizes minus union size is at most $(j-3)r+2$. Every pair, then every triple, meets. The minimum pair size $m=t+s$ exceeds $t$. Under $3r<16t$, cover a minimum intersection by $j=\lceil m/t\rceil$ units of size $t$ in it. Each avoiding edge meets the original union in at least $m+t$. Thus $(j-1)r-(j+1)m-jt+3>0$, forcing $j=2$ and $3s\le r+2-5t$.

Put $h=\min|E\cap K|=2t+c$, $k=|K|$, $\theta=r+3+k-4h$. Since $k\ge h+t$, write $c=1+b$, $b\ge0$. With $\delta=r-5t$ we have $1\le\delta\le(t-1)/3$, $\theta\le\delta-b$, $s\le\delta$. A pair sharing $\ge\theta$ points outside $K$ forces every triple containing it to have more than $t$ common points. Otherwise avoid the intersection and obtain four-edge excess $\ge4h-k+\theta=r+3$. Thus $\theta>0$ by taking a minimum pair and omitting $t$ of its points.

CHECKED. Fix $A$ attaining $h$ and $C=A\cap K$. Take $W\subset K\setminus A$ of size $\theta$ and disjoint $T,U\subset C$ of size $t-\theta$. Choose $H,J$ avoiding $W\cup T,W\cup U$. If the triple with $A$ has $\le t$ common points, $v$ outside, a fourth edge avoids them and as much of $W$ as possible. The extra excess is at least $2v+\min(\theta,t-2\theta-c-v)\ge\theta$ since $3\theta+c\le t$. Thus $A,J$ share at least $\theta$ outside. Now any edge $H$ missing $t-s$ of $C$ shares $\ge\theta$ outside with $A$, by choosing $U$ disjoint from those omissions and using $2\theta+c+s\le t$ on the triple.

Finally take a minimum pair $E,F$, $q=|E\cap F\cap C|$, labeling $|E\cap C|\le(h+q)/2$. Choose $H$ missing $s$ points of $E\cap F$ (as many in $C$ as possible) and $t-s$ further points in $C$ favoring $E$. The triple $A,H,E$ has more than $t$ points but at most $(c+q+2(s-q)_+)/2\le t-\theta$ in $K$. So $E,H$ share $\ge\theta$ outside, contradicting $|E\cap H\cap F|\le t$.

## Limits

The dense trace is an extra hypothesis. The paper reports a Lean proof for finite families, not replayed here. The weaker unconditional improvement requires separate split comparisons.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. A family of Wilson defects does not obey the local common-point rule.
- Erdős 616 (2026-12-26) · ARGUED. To reach the stronger constant more broadly, test whether the split construction actually gives $3h-k\ge3t+2$. A core of size $3t$ with $h\le2t$ fails.
