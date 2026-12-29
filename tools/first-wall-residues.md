---
name: Stopping a contour expansion at the first wall residue
does: Replace a multidimensional contour integral by a regular lattice sum plus lower-dimensional integrals with just one residue operation each.
use_when: Forbidden congruences depend on the coordinates already summed and later variables move the remaining poles.
kind: comparison
field: Chern–Simons matrix integrals
status: proved
checked: CHECKED by Codex by a telescoping derivation and a coincident-pole test, analytic inputs to CQ 3.15 not rederived
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/chern-simons-matrix-models.html §3, CQ 3.14 and §6, CQ 1.29, 1.35 and 3.15
found: 2026-12-28
---

## Statement

PROVED decomposition in CQ 3.14 using CITED strip comparisons. CHECKED abstract version. Order \(N\) variables and let \(W\) be a finite integer window, \(\ell\ge1\) a modulus. Call a prefix \(m\in W^j\) regular if no two entries agree modulo \(\ell\). Use integrals with their oriented differentials. Suppose that after **each regular prefix**, for almost every remaining tuple \(u\), the next one-dimensional rule is
\[
 \int_{C_j} f_m(z,u)\,dz =
 \sum_{b\in W:\, (m,b)\ {\rm regular}} f_{m,b}(u)+R_m(u).
\]
Here \(f_{m,b}\) denotes the corresponding specialization, and \(R_m\) includes the complete wall residues with contour signs. Require absolute integrability of all iterated terms on the remaining contours and validity of the indicated specializations. Then
\[
 \int f_{\emptyset}=
 \sum_{m\in W^N\ {\rm regular}} f_m+
 \sum_{j=0}^{N-1}\ \sum_{m\in W^j\ {\rm regular}}\int R_m .
\]
Integrals in zero variables mean evaluation.

## Why it works

CHECKED. Sum the rule at fixed \(j\) over regular prefixes. Its two regular terms are consecutive partial sums with the suffix integrated, hence telescope. Stop expanding any branch at its **first** wall. No independence of the walls is required.

For example, to obtain the one-coordinate rule, integrate \(f_m(z,u)/(1-e^{-2\pi iz})\) around a positively oriented strip. Verify that the end caps vanish and the two long sides combine to the desired integral. At an ordinary integer, \(2\pi i\) times the residue is the sample. At a forbidden integer use the residue of the **product** even if the apparent singularity of \(f_m\) is removable. For \(f_m=1/(z-b)\) the product has residue \(1/2\) there. The source also retains moving walls from unintegrated variables, with suffix shifted by \(-1/2\). Its contributions are subtracted when solving for the discrete sum.

## Limits

A decay direction alone does not prove the strip identity. Check the translated side and all moving poles before integrating over the suffix. Coalescing poles count once with their full order. This procedure controls bookkeeping, with no smallness of the correction implied. The surgery phases and analytic estimates were not checked.

## Tried on

- Yang–Mills (2026-12-28), ARGUED, untested. A representation sum would need a meromorphic interpolation of a fused spin weight with the required shift law. Test a single shared link at the edge of its tensor-product triangle. A missing shift identity or a wall term of bulk size kills the direct use. No such interpolation is in hand.
