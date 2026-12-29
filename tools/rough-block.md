---
name: Isolating a divisibility graph by a rough dilation
does: Copy an induced graph to large scale while excluding all short-ratio edges leaving it.
use_when: An extremal configuration must survive scaling without acquiring new low-height neighbors.
kind: construction
field: Multiplicative combinatorics
status: proved
checked: CHECKED by Codex by cancelling the common divisor and bounding the residual ratio
source: https://doi.org/10.5281/zenodo.25649555 §4.3 Lemma 4.4 pp. 22–23
found: 2026-12-26
---

## Statement

PROVED. Fix odd \(k\ge1\), integer \(m\ge2\). On positive integers join distinct x,y if \(x+y\mid kxy\). Put \(C=\max(100,20km^2)\), \(P>W>C,\ U>W\). Let S be squarefree with all prime factors in \((W,P]\). The graph on \(S,2S,\ldots,mS\) is the graph on \([m]\) by scaling. Suppose no distinct coprime divisors of \(\prod_{p\mid S,\ p\le U}p\) (p prime) have ratio in \([1/C,C]\). If \(m+.02<u/S<m+.08\), no edge inside \([1,u]\) leaves this block with \((x+y)/\gcd(x,y)\le U\).

## Why it works

CHECKED. For internal edges \(i+j\) is coprime to S. For an incident edge write \(x=iS=ga,\ y=gb,\ (a,b)=1,\ h=a+b\le U\). Then \(h\mid kg\), so \(h\mid kiS\). Both \(a'=a/(a,i)\) and \(h'=h/(h,ki)\) divide S and are coprime. Their ratio \(h'/a'\) is greater than \(1/(km)\) and at most \(i(1+u/(iS))<2m+.08\). Thus both equal one. Now \(a\mid i\) makes y a multiple of S and the upper cutoff keeps it inside the block.

## Limits

The separation test is on all coprime divisor pairs, not only primes. This does not isolate the block at large reduced height or count admissible dilations. The application to densities uses additional sieve and collision estimates.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen. Scale multiplication does not preserve Wilson interactions by divisibility.
- Erdős problem 327 (2026-12-26) — PROVED local application in the source. ARGUED, open for other multipliers. First find a small induced graph with a unique optimum containing the required marked vertex.
