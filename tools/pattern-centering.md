---
name: Centering isolated labels without deleting their constraints
does: Cancel independent families in a truncated expansion and bound how many roots can survive across layers.
use_when: Deleting variables can change contact components, and the microscopic and reference expansions have separate cutoffs.
kind: multiscale
field: Boltzmann–Grad limit
status: proved
checked: CHECKED by Codex by deriving the inversion, a two-label failure of unrestricted deletion and the disjoint path count.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Boltzmann-Grad-limit-for-stable-radial-potentials-on-regular-kinetic-intervals-September-23-2026/paper.pdf §§4.1, 4.3–4.4, inversion, matched cancellation and root counts (03-centering.tex)
found: 2026-12-22
---

## Statement

PROVED. On a finite labelled array $R$ let a pairwise contact rule induce a graph whose restriction to any subarray is the induced graph. Write $\iota_D^R$ for the indicator that every member of $D$ is isolated in the **full** graph, $f_D=\prod_{i\in D}f_i$ for prescribed reference factors and $F_A$ for arbitrary functions of subarrays. Then
$$
 E_R=\sum_{D\subset R}(-1)^{|D|}\iota_D^R f_D F_{R\setminus D},\qquad
 F_R=\sum_{D\subset R}\iota_D^R f_D E_{R\setminus D}.
$$
For normalized nonnegative one-body densities on product spaces each transform costs at most $2^U$ in the maximum $L^1$ norm through order $U$.

In a finite layered expansion suppose each centered singleton family that is independent at its lower leaves and avoids all other displayed trajectories has the same weight and domain as its reference expansion, apart from the centering sign. Count its root once and impose the same total size $p<K$ in both taggings. These terms cancel. If the remaining root occurrences have disjoint families within each layer, each either terminating at a restart, residual, initial retained factor or marked member, or continuing to a distinct lower root, then for $L$ layers
$$
 H\le L(h_0+r+i)+L^2d
$$
for total occurrences $H$, restart, residual and initial counts $h_0,r,i$ and $d$ distinct marked lives.

## Why it works

CHECKED. Successive disjoint deletions $D,A$ give $\iota_D^R\iota_A^{R\setminus D}=\iota_{D\cup A}^R$. Every nonempty deletion therefore has alternating coefficient zero. There is only one realized partition per array. To pair diagrams toggle the first eligible root. Factorial weights split by $\binom mr/m!=1/(r!(m-r)!)$. An arrow to a surviving lower descendant gives disjoint paths of length at most $L$. A marked life terminates at most one path per layer.

Keep terms that exceed the joint cutoff after substitution separate from the physical stopping remainder. With at most $U$ upper roots and each physical block and reference tree of size $<K$, the former have $K\le p\le(U+1)(K-1)$.

## Limits

Avoidance must include auxiliary paths and detached groups. Direct physical separation is insufficient. For two incident labels and all factors equal to one the constrained centered value is one. Unrestricted deletion would give zero. I did not verify the short-time reference tree approximation or the stopped remainder bounds.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, worth trying. In a 16-copy expansion label whole blocks by their shared link variables. Sum over a coefficient only after checking that relabelling the copies preserves every boundary incidence and every cutoff. First kill test is an isolated pair in the chosen block graph that still shares a plaquette in the expanded integrand. CHECKED. The [folded torus](../work/openai/b24/box-test.md) gives exact cancellation on a restricted family. Discarding non-tree incidences gives a false zero.
