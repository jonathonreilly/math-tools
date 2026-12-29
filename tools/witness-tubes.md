---
name: Annular exclusion and free tubes for a line tension
does: Turn a scale-independent annular disconnection chance into a quantitative perimeter limit.
use_when: A rare decreasing event excludes linking circuits of many sizes without an exponential cluster tail.
kind: multiscale
field: Critical random clusters and gauge theory
status: conditional
checked: Codex checked the dyadic tail, exploration conditioning and line-to-box errors by hand. The annular input was not verified.
source: https://doi.org/10.5281/zenodo.25655212 §§2–5, Lemmas 2–4, Proposition 5 and Theorem 1, pp. 1–5
found: 2026-12-26
---

## Statement

PROVED subject to (A). Use the wired bulk critical $q=2$ nearest-neighbour random-cluster law $\phi$ on $\mathbb Z^3$. For some fixed integers $K\ge3,a_0\ge1$ and $c>0$, assume (A) — in every induced max-norm annulus of radii $a,Ka$, integer $a\ge a_0$, **both boundaries wired together**, the chance of no actual open path across is at least $c$.

A witness pierces a planar rectangular sheet an odd number of times in a finite simple open dual circuit. For perimeter $P$ and shorter side $w$, let $f$ be minus log probability of no witness. For a coordinate half-plane let $a_r(\ell)$ be the same cost excluding only witnesses of diameter $\le r$ with an inside piercing projecting onto a given length-$\ell$ boundary interval. For positive integers $r,\ell$, $b_r=\inf_\ell a_r(\ell)/\ell$ increases to $0<b<\infty$ and
$$
0\le a_r(\ell)-b_r\ell\le C(r+\ell/r),\qquad
|f-b_rP|\le C(r+P/r)\quad(1\le r\le w/100).
$$
Hence $|f/P-b|\le C'/\sqrt w$ for large $w$. By cycle-space parity this $f$ equals minus log free infinite-volume $\mathbb Z_2$ Wilson expectation at plaquette coupling $\tfrac12\log(1+2(1-p_c)/p_c)$ in the exponential sign convention.

## Why it works

CHECKED. Even total crossings of the entire plane force an outside piercing too. A size $[t,2t]$ witness therefore hits a strip of width $O(t)$ around the boundary. Cover a segment of length $L$ by $O(1+L/t)$ fixed-ratio annuli with inner radii about $t/(8K)$. Requiring no crossings keeps nearby clusters smaller than $t$. CITED positive association adds costs. Sum from $r$ dyadically up to $P$ and handle **all** larger sizes with one cover at $P$, giving $O(P/r)$.

For a decreasing test within $3r$ of a segment explore from the outside boundary of its $10r$ tube. With probability at least $\exp[-C(1+\ell/r)]$ exploration misses the test. On each successful transcript the remaining graph has free law. Its test probability dominates the free tube probability by edge closure. Do not condition further on the covering events. In the reverse direction disjoint tubes give a product upper bound by wiring monotonicity. Repeat segments with $30r$ gaps and divide by total length to bound the subadditivity defect. Trim $30r$ from each side end and sum the small scales there for $O(r)$ more. Send lengths to infinity at fixed $r$ to get $b-b_r=O(1/r)$, then take $r=\lfloor\sqrt w\rfloor$.

## Limits

CITED conditional odds input for (A) was not rederived. Wiring the two rims separately changes the probability. Constants depend on the annular data. The cost comparison is multiplicative even for rare events, but allows a critical bulk.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct gap inference. Try charging winding defects once per physical box only after finding a positive monotone representation. A signed spin expansion or any residual area cost kills this comparison. Even a perimeter law here coexists with criticality.
- Shmalo’s critical square-loop problem (2026-12-26) — PROVED conditionally for order two. For larger cyclic groups first test whether the relevant linking event and wired annulus estimate survive.
