---
name: Degree bands in a truncated phase space
does: Preserve failed identities of limited size while forcing nilpotence away from the unit.
use_when: A separating algebra needs to imitate short terms yet satisfy a new long power law.
kind: construction
field: Algebraic logic
status: proved
checked: Hand check by Codex of a sharper band induction and the nilpotence argument. No Lean replay.
source: https://doi.org/10.5281/zenodo.25654512 (pp. 4–6, Definitions 4.1–4.2, Lemma 4.3 and §4.1)
found: 2026-12-26
---

## Statement

PROVED. Let \(A\) be a bounded lattice with a commutative monoid \((\cdot,1)\), residual \(ab\le c\iff b\le a\to c\) and a designated \(0\) making \(x^\perp=x\to0\) involutive. Distinguish \(0\) from bottom. For integers \(L,n\ge1\), form
\[
 M=\{(1,0)\}\cup(A\times\mathbb N_{>0}),\qquad
 P=\{(a,i)\in M:a=\bot\ \lor\ (a\le0,\ i\ge L)\ \lor\ i>n\}.
\]
Multiply first coordinates and add degrees. For subsets set \(X^\perp=\{u:uX\subseteq P\}\), \(cX=X^{\perp\perp}\). Take closed sets, with intersection, closed union, closed setwise product, residual \(\{u:uX\subseteq Y\}\), zero \(P\), unit \(c\{(1,0)\}\), bottom \(M^\perp\), top \(M\). This is another such algebra (CITED phase construction, §3). Every closed set missing \((1,0)\) has power \(n+1\) equal to bottom. Any equation of depth at most \(d\) failing in \(A\) still fails here for \(n\ge2L6^d\) (leaves have depth zero).

## Why it works

CHECKED. In fact \(n\ge2L2^d\) suffices for these basic operations. Say \(X\) tracks \(x\) at cost \(k\ge L\) when it contains \((a,i)\) for \(a\le x,\ i\ge k\), and membership with \(i+k\le n\) implies \(a\le x\). Taking the polar preserves cost and replaces \(x\) by \(x^\perp\). For the upper test multiply by \((x,k)\). For the lower test every partner either has coordinate \(\le x\) or pushes the sum past \(n\). This also proves double closure preserves tracking. Lift a variable by closing its lower test set at \(L\). Top and zero track directly, hence so do their polars bottom and unit.

Meet costs the maximum and so does join by duality. A residual on costs \(k,l\) costs \(k+l\). For the upper test evaluate on \((x,k)\) and use the second set's upper test at \(l\). For the lower, an uncontrolled partner has degree \(>n-k\), and all closed sets contain degrees \(>n\). Product is the polar of the residual into the second polar. The common cost at depth \(d\) is thus \(L2^d\). Testing at that degree recovers the entire principal ideal. Finally the product of \(n+1\) positive degrees lies in bottom even after closure, by \(c(cX\,Y)=c(XY)\), which follows by testing against each polar witness.

## Limits

ARGUED. No finiteness of the new carrier for infinite \(A\). Nilpotence alone need not separate two varieties. The additional twist and power cases in §§5–6 were not independently verified. The sharper cost here is a hand derivation for the untwisted construction.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use. Artificially killing long products would change the Wilson trace. A positive transfer eigenvalue already rules out exact nilpotence on its eigenvector.
