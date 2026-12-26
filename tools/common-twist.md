---
name: One rank-stable curve for a finite list of fields
does: Use a density-one sieve on twists to preserve positive rational rank in several biquadratic extensions.
use_when: Each field requires finitely many distinct character components to have rank zero.
kind: construction
field: Arithmetic statistics
status: proved
checked: CHECKED by hand the character decomposition, dyadic products and union bound. Imported density theorems not checked.
source: https://hexagonmath.org/2612.08117v1 §2, table and subsections on the finite test and twisting
found: 2026-12-26
---

## Statement

PROVED using CITED density results. Let \([x]\) be the squarefree part of \(|x|\) for a nonzero integer. Encode \([x]=2^\epsilon b\) with \(b\) odd by \(2^\epsilon(b\bmod8)\). For a finite list of biquadratic fields with radicands \(A,B,AB\), require that all triples of codes have the same unordered type, either \((5,2,10)\) or \((5,6,14)\). There is an effective search for a positive squarefree \(n\equiv5\) or \(7\bmod8\), respectively, for which \(E_n:y^2=x^3-n^2x\) has positive rational rank unchanged in every field on the list.

For \(u\) squarefree positive, put \(\delta=(u,2)\). Test
\[
 J(u)=\sum_{2\delta x^2+y^2+8z^2=u/\delta}(-1)^z\ne0
\]
over integer triples for \(u=[nd]\) and every listed \(d=A,B,AB\). In parallel require a rational right triangle of area \(n\).

## Why it works

CHECKED. Tensor the point group with the rationals and split by the four sign characters. Rescaling coordinates by \(d,d\sqrt d\) identifies each nontrivial summand with the twist of index \([nd]\). The code products are \((1,10,2)\) and \((3,10,2)\). CITED Tunnell’s criterion gives zero rank on nonvanishing. The cited density estimate makes vanishing rare among indices congruent to 1, 2 or 3 mod 8. Since \(n\mapsto[nd]\) is an involution on positive squarefrees with output at most \(|d|n\), finitely many failures still cost density zero. CITED Smith supplies positive density for the triangle requirement. Dovetail the search so no negative instance blocks it.

## Limits

No effective waiting time follows, and a zero sum proves nothing about positive rank. Separate rank stability gives no conclusion in the compositum. The transfer to one Diophantine equation uses another cited theorem.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use seen. A density-one statement for each fixed list gives no bound on a growing list of sectors.
