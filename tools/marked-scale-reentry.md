---
name: Charging exceptional bands by rank in the scale list
does: Recover a power lower bound with a fixed multiplicative penalty per exceptional dyadic band regardless of its location.
use_when: A theorem bounds how many scales fail but gives no useful bound on the last failure.
kind: multiscale
field: Additive number theory
status: proved
checked: Rank induction, dyadic clearance and overlap constant by Codex
source: https://github.com/Javilop/erdos-1146-digit-changes/blob/fb0903a5ac8345308225796037c718f40162fa79/paper.tex §§3–4, How many scales can fail and An array beside a triangle
found: 2026-12-26
---

## Statement

PROVED in §4. Here is the induction isolated from the digit problem. Fix $p\ge32$ integral, $K\ge2^{p^2}$, $\epsilon=(1+32/p)/\log_2 K$, $D=2^{100}p^8$, and marked dyadic integers. Write $B(H)$ for their count up to $H$. Let $F(H)\ge H$ be nondecreasing on positive integers. For $H>2^{14}p^2$ with no mark in $(H/(4096p^2),H]$, assume
$$96H^{2-\epsilon}\le (4+16384p)F(H)+72F(H)\sum_{\substack{4096p\le b\le H\\ b\ {\rm marked}}}\frac{b^{2-\epsilon}}{F(\lfloor b/(4096p)\rfloor)}.$$
Then $H^{2-\epsilon}\le D^{1+B(H)}F(H)$.

## Why it works

If a mark is near the top, recurse at $b/2$. The cost is at most $(8192p^2)^2$ and one mark disappears. Otherwise $s=\lfloor b/(4096p)\rfloor\ge b/(8192p)$ and $1+B(s)\le B(b)$. Each ratio is bounded by $(8192p)^2D^{B(b)}$. CHECKED. The ranks are distinct, so the sum of powers is at most $2D^{B(H)}$. These constants and the small base case fit in $D$.

In the source $F$ is the minimum over positive odd $a$ of the number of pairs $1\le h\le H$, $0\le j<\lceil512pH/\log_2 3\rceil$ with $\|a3^j/2^h\|_{\mathbb R/\mathbb Z}\ge1/24$. Beside each interior triangle in band $b$ copy a smaller array at a new odd numerator. The error is below $1/(24\cdot2^i)$ at denominator $2^i$, less than the threshold clearance since $3\nmid 2^i$. A parent pair can belong to at most 18 copies by packing disjoint triangles of area at least $b^2/2$ in a square of side $3b$. Charging the band costs at most $18\cdot4=72$ times the displayed ratio.

## Limits

The hard inputs are the displayed recurrence and the number of marks. A CITED quantitative subspace theorem bounds the number of rational relations. Tied minimum 3-adic valuations localize the scales of each relation. I did not verify the theorem constants or every boundary strip. A gain tending to zero on prefixes does not prove a strict gain of the infimum.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Open, worth testing if a renormalization argument bounds the number of bad scales uniformly. Require a restart on smaller data in the same controlled class and bounded overlap of the copies. A single exceptional band with loss depending on its location breaks this argument.
- Erdős 1146 (2026-12-26) · ARGUED. A positive uniform prefix improvement still needs a stronger gain or an additional rigidity argument.
