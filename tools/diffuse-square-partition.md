---
name: Slowly varying square partitions with small Gram sum
does: Split diffuse measures into a bounded number of smooth-scale windows with small total squared overlap.
use_when: Mass escapes every fixed ball and the sum of squared filters must be exactly one.
kind: multiscale
field: Harmonic analysis
status: proved
checked: CHECKED by Codex by summing Gram entries rowwise with the later residual.
source: https://github.com/long-mathematics/schrodinger-observability/blob/d218d65931150c960519dd1bea356ef6f2c433de/papers/diffuse.pdf §3, Lemma 4, p. 4, used in §4, pp. 5–6
found: 2026-12-28
---

## Statement

PROVED. For finitely supported probability measures $\mu=\sum_k\mu_k\delta_{p_k}$ in the plane along a sequence, suppose $\sup_z\mu(B(z,A))\to0$ for every fixed $A$. For fixed $0<q<1$ and sufficiently late terms there are at most $1+1/q$ continuous $a_i:\mathbb R^2\to[0,1]$ with $\sum_i a_i^2=1$ everywhere, oscillation $o(1)$ uniformly on every fixed-radius disk, and
\[
 \sum_{k,l}\mu_k\mu_l\Big(\sum_i a_i(p_k)a_i(p_l)\Big)^2\le Cq .
\]
The paper uses points on a circle. The proof uses only the stated disk hypothesis.

## Why it works

Start $c_1=1$. While $\int c_i^2d\mu>q$, find a minimum-radius disk $B_i$ with residual mass at least $q$. Take a fixed rescaled continuous bump $s_i$ equal to one there and zero off $2B_i$. Set $a_i=c_i s_i,\ c_{i+1}=c_i\sqrt{1-s_i^2}$ and include the last residual as a window. Every radius tends to infinity by the hypothesis, hence slow variation.
 
CHECKED cover $2B_i$ by a fixed number of half-radius disks to get $\int_{2B_i} c_i^2d\mu\le Cq$. For $G_{ij}=\int a_i a_jd\mu$, Cauchy–Schwarz and $\sum_{j\ge i}a_j^2=c_i^2$ give $\sum_{j\ge i}G_{ij}^2\le(Cq)^2$. The last diagonal costs at most $q^2$. Expand the desired sum as $\sum G_{ij}^2$.

## Limits

Order the limits with $q$ fixed first. Any atom of mass $m$ costs at least $m^2$. In the application a signed low-frequency part still needs CITED sampling and the high differences need bounded overlap. I did not audit all angular mode estimates.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED test a proposed diffuse decomposition by examining its vacuum atom before splitting. Even after removing it, small normalized Gram sums do not bound unnormalized trace weight. No direct estimate.
- Planar thick-set observation (2026-12-28) — PROVED in combination with light angular blocks and moment bounds. The spectrum need not be diffuse for arbitrary data.
