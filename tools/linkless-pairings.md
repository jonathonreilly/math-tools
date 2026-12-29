---
name: Three-pairing obstruction from linking parity
does: Exclude simultaneous disjoint linkages by canceling their projected crossings against fixed auxiliary paths.
use_when: Two hubs have four common terminals with a connected attachment beyond them.
kind: rigidity
field: Topological graph theory
status: proved
checked: CHECKED by Codex by expanding the three parity constraints
source: https://hexagonmath.org/2612.09581v1 pp. 6–7, Lemmas 2.11–2.12
found: 2026-12-28
---

## Statement

**PROVED.** Let a finite graph admit a spatial embedding with even linking number for each pair of vertex-disjoint cycles. Let \(a,b,c,d\) be distinct common neighbors of distinct \(u,v\). In \(H=G-\{u,v\}\) suppose one component outside the four terminals touches all four. Then at least one partition into pairs cannot be joined by two vertex-disjoint paths in \(H\).

## Why it works

**PROVED.** In that component plus attaching edges choose paths \(P_i\) from terminals to \(z\), with the last three internally disjoint and meeting only at \(z\) (take a tree median). Use mod-two overcrossings \(B(X,Y)\) in a regular projection. Set \(U_i=ui,V_i=vi,K_i=U_i+V_i\) in edge chains. Define
\[
 r_{ij}=B(U_i,V_j)+B(V_i,U_j)+B(P_i,K_j)+B(K_i,P_j).
\]
For a realized \(ij|pq\), close the first path through \(u\), second through \(v\), then swap hubs. Adding cancels path–path crossings. Replace the first path by \(P_i+P_j\) against \(K_p+K_q\) since their difference decomposes into cycles disjoint from this square. Likewise for the second.

**CHECKED.** The remaining sum of the four \(r\)'s from the first pair to the second is zero. Put \(a\) first in all three partitions. Each \(r_{ai}\) occurs twice, leaving both directions of every pair among \(b,c,d\). These count each independent-edge crossing of the subdivided \(K_{3,3}\) once, contradicting **CITED** odd parity.

## Limits

The paths for different pairings need not coexist. The common attachment is essential to this proof. I did not audit the entire discharging argument.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — No use seen. Spatial parity alone would persist for abelian fluxes and gives no quantitative suppression.
