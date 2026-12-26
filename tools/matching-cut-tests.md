---
name: A short list of matching tests for vertex deletion
does: Certify residual vertex connectivity using neighborhood counts and a fixed family of endpoint sets.
use_when: A random deletion concentrates on fixed sets but a union bound over all separators is too costly.
kind: local-to-global
field: Graph theory
status: proved
checked: Codex checked the open-neighborhood cover and the matching sizes including rounding.
source: https://github.com/openai/math/blob/25d68c071b/preprints/A-linear-list-coloring-bound-in-terms-of-the-Hadwiger-number-September-23-2026/paper.pdf §2, cut test, §3, connected complement
found: 2026-12-26
---

## Statement

PROVED. Let a finite simple $k$-connected graph $P$ have at most $n$ vertices. Take $k\ge32$ (CHECKED sufficient) and $s=\lceil10(n/k)\log(2n)\rceil$. One can preselect at most $(n+1)^{s+1}$ matchings of size $\lfloor k/8\rfloor$ so that $P-U$ is $\lfloor k/32\rfloor$-connected whenever every vertex has at least $k/2$ neighbors outside $U$ and $U$ contains fewer than $k/32$ endpoints of each matching.

## Why it works

PROVED. For each set of at most $s$ vertices take the union of their open neighborhoods. If both sides of the resulting cut have size at least $k/3$, store one crossing matching. A smaller maximal matching would give a separator of size below $k/4$. If a separator $Z$ of size below $k/32$ survives deletion, each of two anticomplete sides has internal minimum degree above $k/3$. Draw $s$ times uniformly on one side. The probability of missing some vertex's entire neighborhood is at most $n\exp(-ks/(3n))<1$. Thus one stored cut contains the whole side and excludes the other.

## Limits

CHECKED. All its matching edges must hit $U\cup Z$, accounting for fewer than $k/16$ edges while $\lfloor k/8\rfloor\ge k/16$. For small $k/n$ the list may still be huge. The method controls connectivity after deletion, without any expansion estimate.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use. For the physical lattice $k$ stays bounded while the volume grows. The test list is then too expensive for a uniform probability bound.
- Random vertex faults in highly connected graphs (2026-12-26) · ARGUED. Apply concentration only to the predetermined matchings and one fixed neighborhood per vertex.
