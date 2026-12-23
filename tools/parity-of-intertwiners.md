---
name: Parity of real intertwiner spaces
does: Exclude a real involution on a direct sum even if a proposed symmetry mixes its summands.
use_when: A block has negative-square real conjugation symmetry and an odd-dimensional real commutant.
kind: algebraic
field: Matrix analysis
status: proved
checked: CHECKED here by hand, the Hom-space action with entrywise conjugation
source: https://arxiv.org/pdf/2612.31952v1 §3.4, Lemma 3.4.19, case e = 2
found: 2026-12-22
---

## Statement

PROVED obstruction in the source's two-dimensional block case. CHECKED general version. For complex square matrices $D,B$, set
\[
 H(B,D)=\{Z\in M_{\operatorname{size} B,\operatorname{size} D}(\mathbb R):BZ=ZD\}.
\]
Assume a real $J$ with $DJ=J\bar D$ and $J^2=-I$. If a real $P$ exists with $BP=P\bar B$ and $P^2=I$, then $\dim_\mathbb R H(B,D)$ is even. In particular if $B=D\oplus B_+$, $\dim_\mathbb R H(D,D)$ is odd and $B_+$ admits such a $P_+$, the entire $B$ cannot admit $P$.

## Why it works

CHECKED $Z\mapsto PZJ$ preserves this real space since $\bar B Z=Z\bar D$ and $\bar D J=JD$. Its square is minus the identity, giving a complex structure. Stack rows to split $H(B,D)$ into the two Hom spaces. Their dimensions add even when the hypothetical $P$ need not respect the splitting.

For example $D=bJ+i\operatorname{diag}(1,-1)$ with $b$ real nonzero and $J$ a quarter turn works. Commuting over the reals with both parts leaves only scalar matrices.

## Limits

The bar is entrywise. The test needs real intertwiners. Even dimension alone does not construct an involution. I did not audit the paper's thresholds for all pattern codes.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no gap consequence seen. Even multiplicity alone leaves arbitrarily small excitation energies.
- Joint matrix symmetry classification (2026-12-22) — PROVED use in the lower bound of Lemma 3.4.19. Try it before imposing artificial restrictions on how a symmetry acts on the blocks.
