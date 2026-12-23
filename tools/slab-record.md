---
name: Finite records for separating slabs
does: Encode a thick separator at a slowly varying mesh with an explicit bit budget.
use_when: A Markov separator must retain two interior observations and both endpoint records.
kind: multiscale
field: Mathematical physics
status: conditional
checked: Scan identifies loss of a shared bit as a failed coarsening
source: [Abdul-Hadi, retained records](https://github.com/nazeeh111/yang-mills-existence-mass-gap/blob/2b6a78ae7c14ed9453af5314aa8ee58ddef250be/paper/retained-bridges.tex#L114-L211) [tower and estimate assumptions](https://github.com/nazeeh111/yang-mills-existence-mass-gap/blob/2b6a78ae7c14ed9453af5314aa8ee58ddef250be/paper/retained-bridges.tex#L271-L405) [Separator and quantization arguments](https://github.com/nazeeh111/yang-mills-existence-mass-gap/blob/2b6a78ae7c14ed9453af5314aa8ee58ddef250be/paper/retained-bridges.tex#L418-L592) [2026-12-19 L149–158](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-19-astra63.md#L149-L158)
found: 2026-12-19
---

## Statement

Fix $d$ and $\epsilon>0$. Suppose four slabs of width $d/4$ over side $P$ have $O_d(P^3 a_r^{-4})$ compact SU(2) link coordinates each, $a_r^{-1}=O((\log P)^{2+\epsilon/8})$. Quantizing each at resolution $P^{-6}$ takes $O_d(P^3(\log P)^{9+\epsilon})$ bits per record. If the retained joint log density relative to product Haar oscillates by at most $\eta$ on each joint cell, replacing it by cell means costs at most $e^\eta-1$ in total variation and $O(\sqrt{e^\eta-1})$ in average [bounded covariance excess](three-slab-excess.md) at fixed $0<c<1$. This excess is the supremum of $(|\operatorname{Cov}(f,g)|-c\sigma_f\sigma_g)_+$ for real functions of the two interior records bounded in absolute value by one, conditional on the two endpoints and then averaged over them.

## Why it works

A polynomial-size net costs $O(\log P)$ bits per coordinate. On a cell the density ratio to its mean lies in $[e^{-\eta},e^\eta]$. Integrate conditional variation before the standard-deviation square root.

## Limits

Requires uniform control of oscillation and of information lost in the preceding scale reductions. Erasing an endpoint bit shared by both observations can produce excess $1-c$ from zero.

## Tried on

- Yang–Mills mass gap (2026-12-19): Open. The scale tower needs separate same-level and fine-given-coarse bounds. Move older conditioning data to the other argument by the information chain rule before enlarging to the complete previous field. Conditioning alone need not decrease conditional information. Check the factor-three room and $2^{r-j}$ margins first.
