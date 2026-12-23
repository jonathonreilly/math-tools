---
name: Private rainbow patterns for critical extensions
does: Recognize vertex-critical extensions by independent vertices from minimal patterns of base colorings.
use_when: Many candidate graphs differ only in the neighborhoods of a new independent set.
kind: counting
field: Extremal graph theory
status: proved
checked: CHECKED here, both deletion tests and minimal-pattern pruning by hand
source: https://arxiv.org/pdf/2612.32022v1 §§3.1–3.3 and 4.1–4.2 pp. 5–9, Proposition 4.1 and Lemma 4.2
found: 2026-12-22
---

## Statement

PROVED for $k=4$ in the paper. CHECKED same proof for any $k\ge1$. Let $A$ be a finite simple $k$-chromatic graph and $\mathcal C$ a finite indexed list of subsets of its vertices. For $Q\subseteq\mathcal C$ add one independent new vertex per selected index, adjacent exactly to its set. For each proper $k$-coloring of $A$ form the pattern of indices seeing every color. Keep only inclusion-minimal patterns $\mathcal P$. For each $v\in A$ do the same on $A-v$ after deleting $v$ from all neighborhoods, keeping their original indices, to get $\mathcal D_v$.

The extension is $(k+1)$-chromatic and deleting any vertex lowers that number iff $Q$ hits every $P\in\mathcal P$, each $C\in Q$ has some $P$ with $Q\cap P=\{C\}$, and each $v$ has some $D\in\mathcal D_v$ disjoint from $Q$.

## Why it works

A coloring extends iff every chosen neighborhood misses a color. All new vertices can use one fresh color if necessary. Deleting a new vertex therefore requires a pattern private to its index. Once all patterns are hit, shrinking a private pattern to a minimal one retains that index. Disjointness also survives shrinking. During enumeration branch on members of an unhit pattern and stop when any selected index loses all private candidates or any old vertex loses all disjoint deletion patterns.

For a diamond-free base, preserve exclusion of $K_4-e$ as a subgraph by requiring maximum induced degree one or less in each neighborhood, no old edge in it with an old common neighbor, and independent pairwise intersections. These conditions count common neighbors of each new and old edge.

## Limits

An isolated old vertex exposes the failure of using private patterns alone. The pattern generation can itself be exponential. I did not replay the exhaustive search, automorphism reductions or computational lower bound.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no use seen. New variables interacting with one another destroy the extension test.
- Higher vertex Folkman numbers with forbidden diamond (2026-12-22) — ARGUED try the same pruning on one higher chromatic base. Count minimal deletion patterns first to test memory feasibility.
