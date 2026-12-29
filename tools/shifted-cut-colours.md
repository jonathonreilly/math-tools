---
name: Separating thickened colour classes with shifted periodic grids
does: Partition a torus into D plus one colours whose thickened classes split into uniformly bounded and separated pieces.
use_when: One needs several correctable neighbourhoods despite periodicity, leftover strips or irregular occupancy.
kind: local-to-global
field: Geometry of local quantum codes
status: proved
checked: Codex checked the short circumference case, residual arc and separation after thickening.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/bravyi-koenig-protected-gates.html §5, BZ 1.4, used in §6 BZ 1.3
found: 2026-12-28
---

## Statement

**PROVED** in BZ 1.4. Let \(D\ge1,\ R,r\ge0\) be integers. For every integer \(L\ge1\), equip \((\mathbb Z/L)^D\) with the maximum cyclic coordinate distance. There is a partition into \(D+1\) possibly empty classes \(A_j\) such that \(N_R(A_j)\), its closed \(R\)-neighbourhood, is a union of pieces of size at most
\[
 B=[2(D+1)(2(R+r)+1)]^D
\]
whose distinct pieces have distance greater than \(r\). The cells used to define pieces may depend on \(j\). A subset of sites inherits the same bound.

## Why it works

**CHECKED.** Write \(h=2(R+r)+1,\ b=(D+1)h\). If \(L<2b\), use one piece and one colour. Otherwise take \(\lfloor L/b\rfloor\) successive arcs of length \(b\) with the remainder added to the last. On each coordinate circle shift all arc starts by \(jh\) for colour \(j=0,\ldots,D\). Consecutive cut locations across all colours are spaced at least \(h\), including across the wrap. Each coordinate of a site has at most one colour cut within \(R+r\). At least one colour survives all \(D\) vetoes. Choose the first.

Intersect the thickening of colour \(j\) with its product cells. If two thickened sites are within \(r\), both are within \(R+r\) of a single original site of colour \(j\), hence cannot cross any of that colour's cuts. Each coordinate arc has fewer than \(2b\) sites.

## Limits

The bound grows as the \(D\)-th power. A bound on the number of sites is not a bound on total degrees of freedom at a site. For another metric the thickening and interaction distances must dominate the coordinate distances used here.

## Tried on

- **ARGUED — Yang–Mills (2026-12-28), open as a partition device.** Use four classes on a three-dimensional transfer face, assigning a positive link to its tail. Test the conditional independence of the thickened pieces after the interior is integrated out. Locality of the original action alone does not give it. A fixed physical range would also make the lattice cell bound diverge.
- **PROVED — protected logical gates (2026-12-28), worked** in BZ 1.3 with at most \(c\) qubits per site and distance greater than \(cB\).
