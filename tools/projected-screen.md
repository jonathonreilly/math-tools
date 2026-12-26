---
name: Exponential attenuation through observable edges
does: Prove resolvent decay across a shield while allowing an uncontrolled inverse on hidden coordinates.
use_when: The observation estimate closes against absorption and only edges inside observed sets are charged.
kind: decay-and-gaps
field: Operator theory and random media
status: proved
checked: Closed the quadratic inequality and localized the inverse perturbation to the observed coordinates (Codex, by hand)
source: OpenAI 261 [§8, projected screening and shield comparison](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Pure-Point-Spectrum-for-the-Two-Dimensional-Anderson-Model-at-Every-Positive-Disorder-September-23-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED at each fixed stage. CHECKED matrix version. On a finite graph let $H=H^*$ have off-diagonal entries only on edges and off-diagonal absolute row sums bounded by $L$. Let $Y$ have columns supported on individual vertices, $J$ embed a subset of coordinates, $\Pi=[J\;Y]$, and $G=(H-iYY^*)^{-1}$ exist. Assume for all $u=G\Pi w$

$$
 \|J^*u\|\le C(\|w\|+\|Y^*u\|).
$$

Charge any subset of edges with both ends in $J$ one, and all other edges zero. If two sets of columns of $\Pi$ have cost distance at least $t$, the block between them of $\Pi^*G\Pi$ has operator norm at most $C'e^{-st}$, with $s>0,C'$ depending only on $C,L$. The full inverse norm is absent.

## Why it works

CHECKED. Put $A=\|J^*u\|, B=\|Y^*u\|, W=\|w\|$. Imaginary parts give $B^2\le(A+B)W\le(CW+(C+1)B)W$, so $A+B\le M W$ for a constant depending only on $C$. Let $F$ be distance from the source in this cost, truncated at $t$. Conjugating the inverse's denominator by $e^{sF}$ changes it by $J D_s J^*$ with $\|D_s\|\le L(e^s-1)$ by row and column sums. Choose $s$ so that $ML(e^s-1)<1/2$. The resolvent identity now needs only $(I+D_s J^*GJ)^{-1}$. Thus the weighted compressed inverse has norm at most $2M$, giving the claim.

PROVED use. Two systems with the same inner region and intact shield obeying these estimates have exponentially close inner responses if all crossings cost at least $t$. Cut off the first solution between distances $t/3$ and $2t/3$ in the common region. The commutator source lives on observed edges where the first response is exponentially small. The second projected bound corrects it. For this argument the cutoff must vanish before any changed row.

## Limits

CHECKED. A path through entirely unobserved sites may have zero cost at any physical distance. The manuscript constants depend on stage. I did not check the full passage from probabilistic crossing estimates to limiting energy densities.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, open and worth testing. For a reflected transfer resolvent, first exhibit an observation inequality on gauge-invariant channels with constants independent of refinement. Check whether a propagating scalar mode is invisible on the selected edges. Even with visibility one needs $st$ bounded below on a physical slab and a trace summation, since operator decay alone misses multiplicities.
