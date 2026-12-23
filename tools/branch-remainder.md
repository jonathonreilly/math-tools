---
name: Double Taylor cancellation under a product reference
does: Charge a mixed interaction to a product of variances even when the original experiment is tilted.
use_when: A joint likelihood can be moved into a smooth integrand under centered independent branches.
kind: bound
field: Broadcasting on trees
status: proved
checked: Dec 18 scan derived this remainder only, no Lean replay
source: [Gavin McCracken, 18 December tree release, README L97–125, 238–259](https://github.com/gavinMcCrackun/Root-Bit-Reconstruction-with-Asymmetric-Channels-on-d-ary-trees/blob/8175016fde72c69a3a91ac45bc8016c797c5a830/README.md#L97-L125) [2026-12-18 L105–109](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-18-astra63.md#L105-L109)
found: 2026-12-18
---

## Statement

For independent centered real $X,Y$ in bounded intervals and $C^4$ function $f$ on their rectangle, $|E[f(X,Y)-f(X,0)-f(0,Y)+f(0,0)]|\le\|\partial_{xxyy}f\|_\infty EX^2 EY^2/4$.

## Why it works

From the axis-subtracted $g$ remove $xg_x(0,y)+yg_y(x,0)-xyg_{xy}(0,0)$. This integrates to zero and leaves two second-order integral remainders.

## Limits

Retain the entire Bayes weight inside $f$. Dependent branches can retain a first-order product even when both are centered.

## Tried on

- Yang–Mills mass gap (2026-12-18): Open. First construct independent child separators. The actual cylinder prior cannot be replaced by a product.
