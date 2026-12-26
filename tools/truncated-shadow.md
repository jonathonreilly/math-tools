---
name: Truncated boundary transfer on a closure system
does: Charge the simultaneous loss of forced bits to one directional boundary with a fibre-size cutoff.
use_when: Weights decrease on closed sets and an omitted coordinate is forced by several generators.
kind: counting
field: Extremal set theory
status: proved
checked: CHECKED by Codex by regrouping the edge contributions and testing the truncation breakpoints
source: https://hexagonmath.org/2612.08301v2 §3, transfer inequality, with §§4–8 for its use
found: 2026-12-26
---

## Statement

PROVED. Let \(E\ne\varnothing\) be intersection-closed on \([d]\), \(W:E\to(0,\infty)\) decreasing weakly under inclusion. For \(y\) in its down-set \(K\), let \(X=x(y)\) be the intersection of members containing \(y\), \(J_X=\#x^{-1}(X)\), \(O(y)=X\setminus y\). For \(\lambda\ge0\) set
\[
 v_\lambda(y)=W(X)(1/J_X-\lambda)_+,\quad
 w_\lambda(y)=\frac{W(X)}{J_X}\min(1,(2-\lambda J_X)_+)
\]
and zero off \(K\). In each direction \(i\),
\[
 \sum_{y\not\ni i}|v_\lambda(y+i)-v_\lambda(y)|
 \ge 2\sum_{y\in K,\,i\in y}w_\lambda(y)|O(y)\setminus x(y-i)|.
\]
Both sums are unnormalized. At zero the spread-out mass on each fibre is exactly \(W(X)\).

## Why it works

Group edges from closure \(X\) to \(Z=x(X+i)\) with \(i\notin X\). All \(J_X\) generators give edges. Write \(u=J_X/J_Z,\ r=\lambda J_Z,\ h=|Z\setminus(X+i)|\). In units of \(W(Z)\), the left pays at least \((1-ru)_+-u(1-r)_+\), and the demand is \(2hu\min(1,(2-r)_+)\). Appending arbitrary subsets of the \(h\) extra bits after \(i\) gives \(2^hu\le1\).

If \(Z-i\notin E\), appending all extra bits without \(i\) gives another generator, hence \((2^h+1)u\le1\). For \(h>0\) check \(r=0,1,2\) by linearity and \(2^h\ge2h\). Otherwise all generators of \(Z\) contain \(i\). Incoming \(u\)'s sum to one, with one zero-loss arrow. With \(q\) other arrows their total demand is at most \(q\min(1,(2-r)_+)\), paid by at least \(q\) up to one and \(q+1-r\) from one to two for \(q\ge1\).

## Limits

CHECKED. In the second case \(q+1-r-q(2-r)=(q-1)(r-1)\). An individual \(h=1,u=1/2,r=1\) arrow would pay only half its demand. Grouping is essential. I did not run the separate rational certificate for density \(3/50\).

## Tried on

- Frankl’s union-closed sets conjecture (2026-12-26) — Complement the sets and vary the cutoff to distinguish large generator classes in sections. Test any proposed coordinatewise strengthening on the half-share arrow above.
- Yang–Mills — No decreasing closure-fibre representation for Wilson plaquettes identified.
