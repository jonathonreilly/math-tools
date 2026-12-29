---
name: Forcing a third-difference bound by support reflections
does: Extract a cubic rarity factor without assuming invariance under sign flips of a biased law.
use_when: Spatial symmetries negate a statistic and can preserve each small support setwise.
kind: concentration
field: Disordered Ising models
status: proved
checked: CHECKED by Codex using orthogonal products and the exact cubic variance. Cluster estimates and transfer to log odds not independently checked.
source: https://hexagonmath.org/2612.07502v1 — Thermal origin section, two-mark proposition and appendix on mixed differences · [TeX 08](../work/08.txt) lines 269, 657, 674
found: 2026-12-27
---

## Statement

PROVED. On a finite periodic square of side \(L\ge4\) take iid \(z_i\sim\mathrm{Bernoulli}(p)\), \(0<p<1\), \(u=p(1-p)\). Let a real function \(G\) change sign under every reindexing \(i\mapsto t-i\). Its law conditional on any at most two coordinates is symmetric. With \(\Delta_i\) evaluation at one minus evaluation at zero,
\[
 \mathbb E G^2\le u^3\sum_{|I|=3}\mathbb E|(\prod_{i\in I}\Delta_i)G|^2
\]
where the differences are composed. In particular if each triple difference is bounded by \(A e^{-c\,\mathrm{diam}(I)}\) in lattice distance with \(c>0\), then \(\|G\|_2\le C(c)ALu^{3/2}\).

## Why it works

CHECKED. For \(S=\{i,j\}\) take \(t=i+j\). This preserves the product character \(\chi_S=u^{-|S|/2}\prod_{i\in S}(z_i-p)\), with the analogous choice for smaller sets. Orthogonality against every odd function of \(G\) proves the conditioning assertion even for unequal assigned bits. Each squared Fourier coefficient is counted \(\binom{|S|}{3}\) times on the right. Anchor one site and sum exponential squares in two relative displacements.

The paper applies this after subtracting a surviving vertical domino current. With \(X=2(z-p)\) its plaquette contribution after telescoping is \((X_aX_cX_d+X_bX_cX_d-X_aX_bX_c-X_aX_bX_d)/8\) for columns \((a,b),(c,d)\). All \(4L^2\) triples differ, giving variance \(4L^2u^3\).

## Limits

The square-summable spatial estimate is extra input. The method bounds the odd component. A scalar pressure invariant under these reflections does not qualify.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED. The direct pressure test fails by evenness. Try an antisymmetric difference of oriented gluing errors with independent marks. Kill it if inversion fixes the observable, if a one- or two-mark projection survives, or if the triple cost grows in lattice units.
