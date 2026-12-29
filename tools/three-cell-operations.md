---
name: Separating two degree-three stable operations by cell tests
does: Compute a stable cohomology operation on two three-cell spectra to detect both parts of its universal coefficient sequence.
use_when: Ambiguities in a low Postnikov stage act through degree-one and degree-two factorizations.
kind: algebraic
field: Stable homotopy theory
status: proved
checked: Codex checked the cellular groups and the algebra identifying the extension summand.
source: https://hexagonmath.org/2612.06644v1 §§2.1 and 3.2 and §4 steps 2–3
found: 2026-12-26
---

## Statement

PROVED. Write $H$ for Eilenberg–Mac Lane spectra, $S$ for the sphere spectrum and $\eta$ for the stable Hopf map. Form $S/2$ and $S/\eta$ as cofibres. Let $C_1$ be the cofibre of a lift $\Sigma^2 S\to S/2$ of $\eta$ on the top cell and $C_2$ the cofibre of $\Sigma^2 S\to S/\eta$ projecting to degree 2. For abelian groups $M,P$ and $e:HM\to\Sigma^3HP$, precompose with all classes of $C_i\to HM$. This gives an isomorphism
$$[HM,\Sigma^3HP]\longrightarrow
\operatorname{Hom}(M[2],P)\oplus\operatorname{Hom}(M/2M,P/2P),$$
where $M[2]=\ker(2:M\to M)$. In the second test the input $x\in M$ is taken modulo two in the resulting function.

## Why it works

The cell degrees are $(0,1,3)$ and $(0,2,3)$, with degree two attaching the adjacent cells. Thus integral homology is $\mathbb Z/2,\mathbb Z$ in degrees 0,3 and $\mathbb Z,\mathbb Z/2$ in degrees 0,2 respectively. The paper detects nonzero maps to $H_3(HM)=M[2]$ and $H_2(HM)=M/2M$ on universal inputs by $Sq^2Sq^1$ and $Sq^2$. Naturality fixes them. The first test reads the universal coefficient quotient. CHECKED on the kernel, the second pulls back $\operatorname{Ext}^1(M/2M,P)$ along each cyclic inclusion. Splitting the vector space into copies of $\mathbb Z/2$ turns this into precisely the asserted Hom. This proves joint detection.

## Limits

CITED low integral homology of Eilenberg–Mac Lane spectra and Steenrod operations. The tests see stable maps, not just chain maps. The entire Picard classification and realizability argument were not independently checked.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no spectral use seen. Detecting categorical extensions does not bound the energy in any sector.
