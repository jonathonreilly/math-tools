---
name: One randomized routing from all edge prices
does: Replace price-dependent routes by a single distribution controlling every edge.
use_when: Many different scalar boundary inputs must use the same retraction.
kind: construction
field: Optimization
status: conditional
checked: Scan author checked the convex separation and extension implication
source: [22 December grid note, §§2 and 5](https://github.com/tmrajala/ai-mathematics/blob/69315f882a1ff2daba92c8aace17aeb3d2708719/grid-multicut.tex#L280-L335) [The terminal extension argument](https://github.com/tmrajala/ai-mathematics/blob/69315f882a1ff2daba92c8aace17aeb3d2708719/grid-multicut.tex#L814-L973) [linear extension draft, L66–103](https://github.com/tmrajala/ai-mathematics/blob/69315f882a1ff2daba92c8aace17aeb3d2708719/linear-extension.tex#L66-L103) [2026-12-22 L368–375](../reports/arxiv-scan-2026-12-22-astra63.md#L368-L375)
found: 2026-12-22
---

## Statement

On a finite graph consider a finite family of vertex retractions onto terminals with paths joining the images of adjacent vertices. Let $m_e$ count traversals of each original edge over those paths. If for every $\ell\ge0$ some member satisfies $\ell\cdot m\le C\sum\ell_e$, there is one distribution with $Em_e\le C$ simultaneously. Averaging the pullbacks gives a positive linear extension with edge total variation at most $C$ times that of every competitor.

## Why it works

Separate the convex hull of load vectors from the downward box if they are disjoint. A separator must be nonnegative, contradicting the price test. For variation, telescope the competitor along the paths and average.

## Limits

The draft's grid rounding uses unit deletion costs, full dyadic grids and shifted bands of terminal distance. No general weighted rounding result follows from the conditional lemma.

## Tried on

- Yang–Mills mass gap (2026-12-22): Open. Test a bottleneck price before routing many stress components. Noncommuting transport needs a holonomy correction beyond scalar variation.
