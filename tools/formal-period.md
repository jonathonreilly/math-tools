---
name: Removing a higher-order period before analytification
does: Identify an algebraic quantized intersection with its analytic version by removing an exact formal one-form.
use_when: A nonproper intersection precludes an automatic comparison and a twist survives in the de Rham model.
kind: algebraic
field: Deformation quantization
status: proved
checked: CHECKED by Codex for the conjugation and the order-one counterexample
source: https://arxiv.org/pdf/2612.40928 Theorem 2.9, Proposition 2.6, Example 2.12 and Theorem 2.13
found: 2026-12-26
---

## Statement

PROVED. Let $S$ be a smooth complex algebraic symplectic scheme with an antiinvolutive deformation quantization algebra $A$ and $L,M$ smooth Lagrangians carrying self-dual simple right and left quantization modules $P,Q$. Require zero intersection period (the formal de Rham class of the residual closed one-form on the intersection). For $\tau:(L\cap M)^{an}\to L\cap M$, analytification gives a quasi-isomorphism
$$(P\otimes_A^{\mathbf L} Q)[\hbar^{-1}]
\longrightarrow R\tau_*((P^{an}\otimes^{\mathbf L}_{A^{an}} Q^{an})[\hbar^{-1}]).$$
Here antiinvolution reverses multiplication and sends $\hbar$ to $-\hbar$, and the self-dual simple modules quantize square roots of canonical bundles with compatible duality. Affineness of the intersection is an additional hypothesis of the subsequent vanishing-cycle identification.

CHECKED usable local criterion. On a smooth formal affine chart with function $f$ whose critical locus is a scheme, the twisted differential
$\hbar d+df\wedge+\alpha\wedge$ with $\alpha=\sum_{j\ge1}\hbar^{2j}df_{2j}$ reduces over formal Laurent series to $\hbar d+df\wedge$.

## Why it works

CHECKED. For $g=\sum_{j\ge1}\hbar^{2j-1} f_{2j}$ the identity $e^{-g}(\hbar d+df\wedge)e^g=\hbar d+df\wedge+\alpha\wedge$ holds coefficientwise. Positive order makes each exponential coefficient finite. PROVED in the paper by completion at the intersection, the formal local module description and a Spencer resolution. Period zero supplies the primitives there. CITED algebraization and comparison for the untwisted-in-higher-orders complex enter Prop. 2.6.

## Limits

CHECKED. At order $\hbar\,dx$ on the affine line with $f=0$, the horizontal equation after division is $u'+u=0$. An entire $e^{-x}$ exists but no nonzero polynomial does. Exactness without order control fails. I did not reconstruct formal locality, descent or the orientation comparison.

## Tried on

- Yang–Mills (2026-12-26) ARGUED · No use seen. Formal Laurent series provide no uniform positive-coupling norm. The source's Remark 2.11 suggests the open comparison for nonexact twists as a further test.
