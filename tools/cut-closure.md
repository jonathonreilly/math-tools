---
name: Exact finite closure of substitution discrepancies
does: Decide all bounded second differences of prefix sums using finitely many joint states.
use_when: An expanding substitution acts on discrepancies with bounded digit errors.
kind: computation-to-proof
field: Combinatorics on words
status: proved
checked: CHECKED by hand including a general invariant radius and the zero-gap flag
source: https://hexagonmath.org/2612.05827v1 §§2–4, Lemma 2
found: 2026-12-22
---

## Statement

PROVED for base 68. CHECKED generalization. Let $a$ be a one-sided fixed point of a length-$m$ substitution on a finite integer alphabet, $m\ge2$. Suppose row $x$ has sum $c+sx$ with $|s|>1$, and digit prefix $h_x(i)$ before digit $i$ lies in $[l,u]$ for $0\le i<m$. Write $P$ for prefix sums of $a$ and $\Delta f=f_0-2f_1+f_2$. For nondecreasing indices $(n,n+H,n+2H+d)$ record $(d,[H>0],x_0,x_1,x_2,w)$ with letters at the cuts and $w=\Delta P$. Restrict to $|d|\le1,|w|\le B$, where
$$B\ge (|c|+2(u-l))/(|s|-1).$$
Exactly the realized states are reachable from the zero triple. Append digits $i,j,k$ to the indices, set $e=md+i-2j+k$, and keep $|e|\le1$. When the flag is false require $j-i\ge0$ and $j-i+e\ge0$. Replace letters by the indicated digits of their rows, flag by its OR with $j>i$, $d$ by $e$, and $w$ by $sw+cd+\Delta h$. Discard $|w'|>B$.

## Why it works

Division by $m$ preserves order and gives $|d|\le(1+2(m-1))/m<2$. Solving backwards gives $|w|\le(B+|c|+2(u-l))/|s|\le B$. Thus pruning cannot remove a needed ancestor. Positive parent gap gives child gap at least one. Here $c=150,s=45,u-l=1500$ give $B=72$.

For output rows of length $N$, totals $V+Sx$, prefixes $U_x(r)$, write each physical cut as $Nn_j+r_j$. Equal spacings force $|d|\le1$. A collision requires $NSw=-\Delta(NU_x(r)-rV)$, bounding the query by twice the range divided by $N|S|$ when $S\ne0$. Keep the actual carry and gap flag.

## Limits

CITED row data and exhaustion. No reconstruction of the long output rows or replay of the billions of offsets. With contraction or unbounded digit errors the backward radius need not exist.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. Untested for a discrete multiscale obstruction. Reject if coarse discrepancies are continuous with no controlled rounding error or fail backward invariance. The direct target is the additive square problem on four consecutive integers.
