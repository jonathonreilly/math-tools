---
name: Containers with nonunit column sums
does: Count connected sets of prescribed closure and neighborhood using bounded fractional edge weights.
use_when: The two bipartite sides have different sizes and the desired flow must also run in reverse.
kind: counting
field: Graph containers
status: proved
checked: CHECKED the flux deficit and final exponent arithmetic, not Appendix A.
source: https://arxiv.org/pdf/2612.37176v2 §5.1, Lemma 5.1, pp. 22–24 and Appendix A
found: 2026-12-28
---

## Statement

PROVED. Let a finite connected simple bipartite graph $X,Y$ have degrees in $[0.49d,d]$, $d\ge10^4$, and any two distinct vertices have at most one common neighbor. Suppose edges have weights in $[c/d,C/d]$, $0<c\le1\le C\le d$, row sums one on $X$, column sums in $[\lambda,\rho]$ on $Y$, $1/2\le\lambda\le1\le\rho\le2$. For nonempty $A\subset X$ connected under sharing a neighbor put
$$[A]=\{x:N(x)\subset N(A)\},\quad a=|[A]|,\quad g=|N(A)|,\quad \tau=\rho g-a.$$
With $\Lambda=\ln d$, $\epsilon=9\cdot10^{-6}$, assume
$$C\Lambda^3/(c\lambda)\le\epsilon d,\qquad \tau\ge\max\{g\Lambda^3/(\epsilon d^2),\,\Lambda^2/\epsilon\}.$$
The number at fixed $a,g$ is at most $|Y|\,2^{\rho g-\lambda\tau/(16\Lambda)}$.

## Why it works

CHECKED. The closed rows send exactly $a$ into the neighborhood, so edges from outside carry at most $\tau$ and number at most $d\tau/c$. PROVED the paper encodes a superset $S$ of the closure and a subset $F$ of its neighborhood with few missed neighbors at each relevant vertex. For small $g-|F|$ encode the missing neighbors explicitly, then choose inside the recovered closure. Otherwise each missed column draws at least $\lambda-C\psi/d$ from outside $S$ if it has at most $\psi$ edges into $S$. This shrinks $S$. After charging the approximation family, $0.54\cdot0.124>1/16$ gives the stated exponent.

## Limits

The size thresholds matter even in a very regular graph. The gain is relative to $\rho g$, which can exceed $g$. The approximation-family estimate in Appendix A remains unchecked here.

## Tried on

- Yang–Mills mass gap (2026-12-28) — ARGUED. No direct use seen. A Wilson surface description would need positive weights and a deficit strong enough after counting all compatible decorations.
- Generalized Dedekind problem (2026-12-28) — ARGUED. For antichains in $[t]^n$ with faster-growing $t$, try a flow whose largest edge is $O(1/n)$. CITED §9.1, p. 42 identifies a second obstruction. Even if the flow improves, the layers controlled by reversed activities and by rank imbalance must still overlap.
