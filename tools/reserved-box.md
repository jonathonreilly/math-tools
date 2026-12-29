---
name: Connecting exterior clusters through a reserved box
does: Turn marginal access to one interior point into a joint connection with no further power of the radius.
use_when: A rare multipoint event factors outside a common region but every naive joining path loses a scale factor.
kind: local-to-global
field: Critical random-cluster theory
status: proved
checked: CHECKED by Codex by deriving the second-moment and threshold bounds below.
source: https://doi.org/10.5281/zenodo.25645838 pp. 3–6, Lemma 2.2 and §3.2.
found: 2026-12-28
---

## Statement

**PROVED.** Use nearest-neighbour critical FK with cluster weight 2 on the integer cube \(Q_b(v)\subset\mathbb Z^3\) of sup radius \(b\), bond parameter \(1-e^{-2\beta_c}\), and *any* partition of the boundary into wired classes. Count connections in the quotient. Set
\(A_b=|Q_b|^{-1}\sum_{y\in Q_b(0)}\phi_c^{\rm free}(0\leftrightarrow y)\)
using infinite volume and \(a_b=\sqrt{A_b}\). For large \(b\), writing \(H_g(y)=P(g\leftrightarrow y)\), every pair of classes satisfies
\[
H_g(v)\le C a_b,\qquad P(g\leftrightarrow h)\ge c\,H_g(v)H_h(v)/A_b.
\]
Hence \(m\) classes each with access at least \(\delta a_b\) coalesce with probability at least \((c\delta^2)^{m-1}\), reducing \(c\) if necessary.

## Why it works

**CITED** inputs include critical pair and wired arm bounds, local reflection of currents and switching. The paper compares \(H_g(y)\) to \(H_g(v)\) throughout a small concentric cube \(B\) by folding to a shell, bounding two visits there and reversing the roles of the points. For current sources \(g,h\) paired with a sourceless current, let \(X\) count vertices of \(B\) in the source component. Give this law total mass \(G(g,h)=P(g\leftrightarrow h)\). One visit has mass \(H_g(y)H_h(y)\). Two visits at \(y,z\) cost at most
\(G(y,z)[H_g(y)H_h(z)+H_g(z)H_h(y)]\).

**CHECKED.** The row sum of \(G\) on \(B\) is \(O(|B| A_b)\) by dyadic summation of the stated pair bound with exponent below 3. With \(u=H_g(v)H_h(v)\), the moments are thus at least \(c|B|u\) and at most \(C|B|^2 A_b u\), respectively. Squaring the first and dividing by the second gives the bound for \(u>0\). Positive association gives the star of \(m-1\) joins.

For an exterior group of marks let \(Y\) be their minimum conditional access. If \(0\le Y\le Ca_b,\ P(Y>0)\le KL,\ EY\ge d a_b L\), splitting at \(d a_b/(2K)\) gives \(P(Y\ge d a_b/(2K))\ge dL/(2C)\). Use association on these increasing group events *before* filling the box. Grouping all old marks together avoids charging them separately.

## Limits

The lower bound is for quotient connections. Exterior paths must realize the identifications. Neither the uniform folding comparison nor the cited critical estimates were independently proved here. Constants deteriorate with the number of groups. A generic second moment without the factor \(A_b\) loses the gain.

## Tried on

- Yang–Mills (2026-12-28), ARGUED. A common slab might join fluxes with two positive visit bounds. No such positive current representation or increasing access event was established for Wilson SU(2). A signed event or a second moment missing the compensating scale factor kills this translation. No direct use yet.
- Critical three-dimensional percolation (2026-12-28), ARGUED. Try the same joint lower bound for separated marked sets. The first open test is a two-visit substitute for switching.
