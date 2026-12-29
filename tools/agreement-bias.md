---
name: Agreement moments for one-way messages
does: Convert row covariance controlled by coordinate coincidences into a lower bound on the number of messages.
use_when: A message partitions product words into arbitrary fibres and the reply can use the entire other word.
kind: bound
field: Communication complexity and streaming
status: proved
checked: Codex checked the square completion, total bias and threshold reduction by hand. No Lean replay.
source: https://doi.org/10.5281/zenodo.25655115 §2.1 pp. 3–7, Lemmas 2.1–2.2 and Proposition 2.3, §2.2 pp. 7–8
found: 2026-12-26
---

## Statement

PROVED. Let $m\ge64$, $L=2m$, $W=[L]^m$, $V=L^m$, $p=(1-1/L)^m$ and $K(x,y)=p-\mathbf1_{\forall i:x_i\ne y_i}$. For integer $0\le b\le m/64$, set $T=(2L)^m/L^b$. For every $B\subset W$ and sign response $g:W\to\{\pm1\}$,
$$32\sum_{x\in B,y\in W}K(x,y)g(y)\le V(3|B|+T).$$
A one-way protocol on $W^2$ with any finite public uniform random seed and error at most $1/3$ on each input for existence of a coordinate agreement therefore needs $s\ge L^b/2^m$ different messages.

## Why it works

CHECKED. The sum over $y$ of the product of rows $x,z$ is at most $V a(x,z)/L$ where $a$ counts agreements. Each joint avoidance factor differs from $(1-1/L)^2$ by at most $\mathbf1_{x_i=z_i}/L$ from above, and products telescope. For fixed $z$, $\sum_x L^{a(x,z)}=(2L-1)^m$, so $\sum_{x\in B}a(x,z)\le b|B|+T$. Thus $R_y=\sum_{x\in B}K(x,y)$ satisfies $128\sum R_y^2\le |B|V(|B|+T)$. Sum $(|B|-8R_yg(y))^2\ge0$ to conclude. Correctness gives expected total correlation at least $2p(1-p)V^2/3\ge4V^2/27$ since $1/2\le p\le2/3$. Comparing after summing fibres yields $sT\ge V$.

## Limits

For a one-pass Hamming-distance tester of a length $n$ evaluation code of degree $<m$ over a prime field of size $\ge n$, $n\ge3m+1$, use the first word as prefix. Interpolate the second word there, change the next symbol and append the remaining evaluations. Any candidate within $m$ agrees with that polynomial on at least $n-2m-1\ge m$ suffix sites, forcing equality. Thus the $m$ versus $m+1$ test needs the stated state count. This argument requires the order and consecutive gap. Small $m$ may give a vacuous bound.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen. Finite description length alone does not bound the excited trace, and a transfer vector need not be a discrete message.
