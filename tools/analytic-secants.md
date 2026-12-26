---
name: Uniform continuation on compact analytic families
does: Controls values and derivatives on a disk by finitely many observations on a segment, even through zero functions.
use_when: A finite-dimensional analytic model coalesces and pointwise identifiability gives no rate.
kind: rigidity
field: Inverse problems
status: proved
checked: CHECKED by Codex by matching the two leading arc coefficients and testing growing-degree failure.
source: https://hexagonmath.org/2612.08194v1, Appendix Analytic secants and stability, Analytic norm comparison
found: 2026-12-26
---

## Statement

PROVED. Let $t$ range over a compact real box. Suppose $B_t(z)$ is entire, jointly real analytic in parameters on a neighborhood of the box, locally uniformly on complex disks. For a fixed nondegenerate real interval $I$ and compact disk $K$, there are a finite grid $G\subset I$ and a family-dependent constant $C$ such that
\[
\sup_K(|B_t|+|B'_t|)\le C\max_{s\in G}|B_t(s)|.
\]
One can sample instead at $\beta+iG$ for a common real shift $\beta$ varying in a compact interval as an analytic parameter. In particular the statement applies to differences parameterized by two members jointly.

## Why it works

Compare the squared integrals $U$ on the segment and $V$ on a larger enclosing circle. They are real analytic. If $V/U$ diverges, apply CITED real analytic curve selection to $U=rV,\ r,V>0$ near $r=0$. CHECKED on that arc write $B=b^m B_*+O(b^{m+1})$ with first nonzero entire coefficient. Both integrals have positive leading coefficients at exactly order $2m$ by the identity theorem, even on the limiting translated segment. Cauchy estimates now control the disk and segment derivative by $\sqrt U$. A grid of mesh radius $h$ loses at most $Ch\sqrt U$ on the segment, absorbed when $Ch\sqrt{|I|}<1$.

## Limits

No effective grid or constant follows. CHECKED the positive monomials $z^n$ on $[0,1]$ have sample maximum at most one but value $2^n$ at two. Even positivity and entireness do not permit a growing family. I did not check the paper’s adaptive minimax lower bound.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED worth testing for a fixed finite-dimensional family of normalized block responses. Compare the same crossed difference on the sampled and desired domains. Kill the proposal if the family grows with the lattice or a singularity approaches the common analytic neighborhood. CHECKED even $K^2 z^K$ vanishes uniformly in the limit on $[0,1/2]$ and grows at one. Open for a uniform family.
