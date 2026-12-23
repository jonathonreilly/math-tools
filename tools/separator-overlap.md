---
name: Overlap of two separator likelihood operators
does: Bound mutual information by the overlap of directions detectable on both sides of a separator.
use_when: Separate measurements of the two conditional laws are easier than their joint density.
kind: bound
field: Information theory
status: proved
checked: Scan author derived overlap, truncation and sign examples
source: [2026-12-20 L53–83](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-20-astra63.md#L53-L83) [2026-12-20 L381–390](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-20-astra63.md#L381-L390)
found: 2026-12-20
---

## Statement

Given a prefix $H$, suppose $X,Y$ independent given $S,H$, with marginal laws $p,q$ and separator law $\nu$ conditional on $H$. Write $a_x(s)=dp_{X|s,H}/dp(x)-1$ and similarly $b_y$. Assume square integrability. Define $A=\int a_x\otimes a_x\,dp$, $B=\int b_y\otimes b_y\,dq$ on $L^2(\nu)$. The conditional joint $\chi^2$ against $p\otimes q$ is $C=\operatorname{Tr}(AB)$ and information is at most $\log(1+C)$. For an orthogonal projection $P$, $Q=I-P$, $\sqrt C\le\sqrt{\operatorname{Tr}(PAP\,PBP)}+\sqrt{\|QAQ\|_{\rm op}\operatorname{Tr}(QBQ)}$, also with $A,B$ exchanged.

## Why it works

The density excess is $\langle a_x,b_y\rangle$. Split inside this pairing and take the triangle inequality outside. Standardized probe covariance squared lower bounds $C$.

## Limits

The two projected kernels need not be orthogonal. For independent signs $s,t$, responses with means $as,bt$ give zero overlap while $as,bs$ give $a^2b^2$ even if only $t$ is retained.

## Tried on

- Yang–Mills mass gap (2026-12-20): Open. Split each opposite slice into eight cubes and use both quarter slices as separator. Conditioning on both earlier prefixes preserves independence. Affinity gives $h\le2I$ by bounding $\langle\sqrt l,T^{D/2}\sqrt l\rangle/\sqrt{Z_D}$ for common marginal $l$. Mean log cost at most $1/12800$ across the 64 pairs suffices.
