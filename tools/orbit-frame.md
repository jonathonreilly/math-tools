---
name: Making a spectral functor exact on a free orbit neighborhood
does: Use invariant determinants to split functors into copies of the identity on a subcategory closed under truncation.
use_when: An eigenobject has free closed spectral orbit but global exactness and tensor-compatible frames are unavailable.
kind: algebraic
field: Geometric Langlands
status: proved
checked: CHECKED by Codex via restriction of covariants, both adjugate identities and naturality of truncation.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Constructible-tame-Hecke-eigensheaves-in-positive-characteristic-October-5-2026/constructible-tame-hecke-eigensheaves-positive-characteristic.pdf §6, equivariant trivialization on the free locus | https://github.com/openai/math/blob/25d68c071b/preprints/Tame-Hecke-Eigensheaves-with-Several-Marked-Points-October-5-2026/Tame-Hecke-Eigensheaves-with-Several-Marked-Points.pdf §5, exactness for multiple flags
found: 2026-12-26
---

## Statement

**PROVED mechanism.** Let $G$ be semisimple connected over an algebraically closed field of characteristic zero, acting on an affine variety $Y$ with a closed orbit $Gy\simeq G$. For each nonzero algebraic representation $V$ of dimension $b$ there exist an invariant $f_V$ nonzero at $y$ and equivariant maps
$$\mathcal O_Y^b\xrightarrow{\alpha}Y\times V\xrightarrow{\beta}\mathcal O_Y^b,\qquad \beta\alpha=f_V I_b,\quad\alpha\beta=f_V I_V.$$
Suppose equivariant bundles act additively and monoidally by endofunctors on a category with a t-structure, the unit acting as identity and invariants acting centrally in degree zero. On objects where each chosen $f_V$ acts invertibly, the associated $V$-functors are copies of the identity and t-exact. That full subcategory is closed under truncations. It includes objects on which invariants act by evaluation at $y$.

## Why it works

**CHECKED.** A basis $v_j$ gives sections $gy\mapsto gv_j$. Restricting regular sections to a closed affine orbit is surjective and taking invariants is exact by linear reductivity (CITED), so the sections extend equivariantly. Their determinant is invariant because the determinant character is trivial. Take the adjugate. After applying the action and inverting $f_V$, the two identities give inverse maps. For a natural endomorphism $f$ of the identity, the truncation adjunction forces $f_{\tau K}=\tau(f_K)$ on either truncation. Thus inversion survives. Use the frames only for exactness and truncate the original coherent maps to retain their compatibilities.

## Limits

A stabilizer acting nontrivially on $V$ precludes a frame. No control of inverse norms follows near a zero determinant. The spectral action, local constancy for moving legs and fusion comparisons were not checked.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, failed as a uniform gauge frame. At the identity link configuration simultaneous conjugation has the full stabilizer. Any global adjoint frame of this form is singular there. [tree-frames](tree-frames.md) gives an integrable inverse under a modified law for a single use per edge.
- Geometric Langlands with nontrivial stabilizers (2026-12-26) — ARGUED, untested. Split off the representations trivial on the stabilizer before seeking exactness.
