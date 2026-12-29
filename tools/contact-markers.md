---
name: Paying for positive kernel terms at other centres
does: Bounds average contacts by grouping triangle terms and assigning a single direction to each near pair.
use_when: A positive definite kernel fails a pointwise sign test only for nearly closed triangles.
kind: bound
field: Sphere packings
status: proved
checked: Codex checked the PSD summation, ratio composition and eight-centre payment by hand.
source: https://doi.org/10.5281/zenodo.25647206 §§16–18, pp. 48–51, especially Proposition 18.1.
found: 2026-12-26
---

## Statement

PROVED (geometric form of the certificate). For any finite packing of \(n\) balls in \(\mathbb R^3\) of radii \(r_i>0\), write \(s_{ij}=(d_{ij}^2-(r_i+r_j)^2)/(4r_ir_j)\) for centre distances \(d_{ij}\). At centre \(i\) list unit directions to

- touching \(j\) with \(r_j\ge r_i/3\), labelled \(u=\min(1,2(r_j-r_i)/(r_i+r_j))\),
- the larger member of a pair with \(0<s_{ij}\le1/10\) at the smaller member only (break ties once), labelled \(u_*=-12/25\). Call this a marker.

Take a finite real feature vector \(V(u)\), vector \(z\) and symmetric matrices with \(\left(\begin{smallmatrix}M&z^T\\z&F_0\end{smallmatrix}\right), F_1,\dots,F_d\succeq0\). Let \(F(u,v,t)=\sum_{l=0}^d V(u)^TF_lV(v)P_l(t)\) with Legendre \(P_l(1)=1\), \(t\) the actual direction dot product, and \(G(u)=2z^TV(u)-F(u,u,1)\). Assume

1. \(G(1)\ge2,\ G(u)+G(-u)\ge2\) on \([-1,1]\), \(G(u_*)\ge0\).
2. Distinct-entry terms \(F\) are nonpositive for any marker involvement or outer separation \(s_{jk}\ge1/10\). For each triangle of contacts the sum over centres listing both others is nonpositive.
3. For \(0<s_{jk}<1/10\), nonmarker terms are at most \(G(u_*)/16\), and nonpositive if either label equals 1 and the other is nonnegative.

Then \(2E/n\le M\) for \(E\) touching pairs. These tests may be imposed over all realizable triples for a universal result.

## Why it works

CHECKED. Positive definiteness on the sphere gives \(0\le M-\sum_jG(u_j)+2\sum_{j<k}F_{jk}\) at each centre. Comparable contacts have opposite labels, others a single 1. For touching triples the raw label for the extreme radii is \((p+q)/(1+pq/4)\) from adjacent ratios. Clip the labels only after computing the angles. For a near pair scaled to radii \(1,R\ge1\), positivity requires a common neighbour radius in \([\min(1,R/3),3]\). PROVED in Lemma 17.1 by bounding azimuthal cosines below \(3/4\) using endpoint concavity. Thus at most eight centres contribute. Their total including the factor two is at most the single marker payment.

## Limits

I did not replay the Bernstein certificates for the geometric count or optimized polynomial, or the reflection-orbit extremum. The method needs bounded multiplicity, including disparate radii.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, open as a test. Group signed loop terms by the same incomplete plaquette pair and pay any positive sum with a shared diagonal square. Check all orientations at a single link and then increase the representation cutoff. Reject a payment that grows with the representation count or is charged on every bulk site. A group-specific inequality is still missing.
- Average kissing number in three dimensions (2026-12-26) — PROVED criterion, exact optimum open in the source. Test whether four-centre cancellations can lower the required marker charge.
