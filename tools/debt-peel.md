---
name: Failed exchange as payment for a deletion
does: Use a failed lower allocation floor to delete an obstruction while strictly reducing debt at every higher floor.
use_when: Several allocations share row totals but have different residual requirements, and repairing every constraint globally is too expensive.
kind: local-to-global
field: Matching and flows
status: proved
checked: CHECKED here by the two directions of the residual exchange, the exact exterior balance and the tight-set exposure argument. No runtime claim.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Almost-Linear-Time-Maximum-Cardinality-Matching-in-Sparse-General-Graphs-September-24-2026/main.pdf §3 bottom surplus, deletion and net debt, exact exchange projection and tight-set alternative
found: 2026-12-22
---

## Statement

PROVED · Let a finite bipartite incidence graph have rows \(r\), bins \(d\) of positive integer weights \(w_d\), and a fixed injection of rows to incident bins. For \(X\) a bin set put \(A(X)=\{r:N(r)\subseteq X\}\), \(h(X)=|X|-|A(X)|\). Each allocation assigns nonnegative amounts \(x_e\) to incidences with sum \(L\) at each row, \(L\) a positive integer. Put \(y_d=L-\sum_{e\ni d}x_e\). At a preserved floor \(c'\) assume nonnegative debts \(p_d\) with \(y_d+p_d\ge c'w_d\).

For integer \(c\ge1\), starting from any integral allocation, one max flow either obtains \(y\ge cw\) everywhere, or finds a nonempty \(R\) with \(Lh(R)<c w(R)\), where \(w(R)=\sum_{d\in R}w_d\). Delete \(R\) and its assigned rows. The remaining graph has an integral allocation meeting \(y\ge cw\). For **each** independently preserved allocation at \(c'\ge c+1\) a local redirect keeps its invariant and reduces total debt by more than \(w(R)\). At most \(h(R)\) deleted bins were free.

PROVED · Give each bin source capacity \((cw_d-y_d)_+\) and sink capacity \((y_d-cw_d)_+\). On each incidence add arcs \(d\to r\) of capacity \(x_e\) and \(r\to d\) of capacity \(L+1\). Take any integral maximum flow \(F\), update \(x'_e=x_e-F_{dr}+F_{rd}\), and if the source fails to saturate take all residual-reachable bins for \(R\). The [local certificate](locked-boundary.md) can recover this set.

## Why it works

CHECKED · A row receives at most \(L\) so its outgoing arcs remain unsaturated. The combined residual capacity from bin to row is exactly \(x'_e\). Hence only captive rows can allocate into \(R\), and they send their full amounts there. Now \(y'(R)=Lh(R)\), and \(y'_d=y_d+F_{\rm source,d}-F_{d,\rm sink}\). In \(R\) every spare is saturated but some deficit remains. Outside \(R\) every deficit is filled and deleting rows only helps.

For any preserved allocation let \(f\) count free bins in \(R\), \(I\) be mass sent outside by the removed rows and \(O\) mass sent inside by surviving rows. Redirect \(O\) to those rows' assigned bins outside, raising recipient debt in equal amounts. Since all captive rows are removed, \(I\le L(h(R)-f)\), and direct balance gives \(O=Lf+I-y(R)\). The net change \(O-p(R)\le Lh(R)-c'w(R)<-w(R)\). Keeping the same floor would remove the guaranteed weight margin.

PROVED · A debt-free floor one gives \(Lh(X)\ge y(X)\ge w(X)\) for every nonempty \(X\). To free two bins \(i,j\), Hall's inequalities are exactly \(h(X)\ge|X\cap\{i,j\}|\). Failure therefore yields a tight \(h=1\) set containing both of weight at most \(L\). Submodularity makes the minimal such set unique by intersection. If each bin is a disjoint odd block admitting a matching leaving any prescribed vertex exposed, and \(i,j\) are joined, the minimal set together with its captives has the same property. To expose a vertex of a bin, assign all captives avoiding that bin. To expose a captive, use the joining edge and assign the rest avoiding both bins. Proper subsets containing both have \(h\ge2\) by minimality and the full set needs one fewer row. This verifies Hall in both cases.

## Limits

The injection and all incidences matter. A set that merely violates a floor need not have the exterior allocation produced by this residual construction. Fractional initial allocations require an appropriate scaling for integral output. The time to locate, update and expand a block is a separate issue.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No direct application. A flow of nonnegative discrepancies through nested constraints would need a genuine spare unit across floors. Replacing signed Wilson coefficients by their moduli does not produce either a fixed injection or a residual inequality. Untested.
