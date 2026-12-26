---
name: Diagonal evaluation to correct a symmetric square
does: Replace a point family with one excess invariant self-extension by a diagonal cone and force off-diagonal vanishing by duality.
use_when: Exchange of two factors acts with opposite signs on the diagonal and excess normal directions.
kind: construction
field: Derived algebraic geometry
status: proved
checked: CHECKED here, the Koszul parity, dimensions and the two-pass duality argument.
source: https://arxiv.org/pdf/2612.39964 §§1–2, (3)–(11), Lemmas 2.3–2.5 and Proposition 2.6, pp. 1–5
found: 2026-12-26
---

## Statement

**PROVED.** Let \(X\subset\mathbb P^5_{\mathbb C}\) be a smooth cubic fourfold, \(F\) its variety of lines, \(\mathcal K=\langle\mathcal O_X(-1),\mathcal O_X,\mathcal O_X(1)\rangle^\perp\) in the bounded coherent derived category and \(\pi\) the left adjoint projection. For the universal line \(L\subset X\times F\), take the cone on \(X\times X\times F\)
\[
 \mathcal O_L(1,0)\boxtimes_F\mathcal O_L(1,0)
 \longrightarrow \mathcal O_{\Delta_X\times F}(1,-1)[3].
\]
The twists here denote the hyperplane class on \(X\) (on the diagonal for the target) and Plücker class on \(F\). Under diagonal adjunction multiply to \(\mathcal O_L(2,0)\) and take the duality class of \(1\in H^0(\mathcal O_L)\) in the indicated degree-three Hom. Use the natural factor swap, then apply \(\pi\boxtimes\pi\boxtimes1\). The resulting kernel induces an equivalence \(D^b(F)\to(\mathcal K\boxtimes\mathcal K)^{S_2}\).

## Why it works

**PROVED.** The naive invariant self-Ext dimensions are \(1,4,7,4,1\), one too many in degree two. Evaluation against the projected diagonal instead gives a Hochschild action. Its degree-two invariant line maps onto the self-Ext line by trace pairing with a nonzero Chern character. **CITED** the rotation equivalence, Hochschild trace compatibility, moduli-space Exts and the Bondal–Orlov criterion in the equivariant setting.

**CHECKED.** Locally the doubled Koszul section restricts to \((s,s)\). Only its symmetric summand has differential, so exterior degree \(i\) of the excess contributes sign \((-1)^i\). In the off-diagonal calculation let \(E\) be the invariant derived Hom. The reduced triangle has first term \(\mathbb C[-4]\) and third term the fiber of \(\mathbb C[-1]\oplus\mathbb C[-3]\to\mathbb C[-1]\). Thus \(E\) is in degrees 1 through 4. Reversing objects and using dimension-four duality removes degree 4. The connecting map from degree 3 to degree 4 must then be an isomorphism. Only degrees 1 and 2 remain. Duality again removes degree 1, forcing the remaining scalar map to be injective and hence onto. Degree 2 vanishes as well.

## Limits

**ARGUED.** The last argument transfers whenever both orders have those triangles and the same duality. The invariant line calculation and global kernel require geometry. I did not reprove the trace and full-faithfulness inputs or independently construct the linearization.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED, no use seen.** A positive transfer trace does not admit subtraction of an excess term by a derived cone without a separate positivity argument.
