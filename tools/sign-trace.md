---
name: A partial trace excludes mixed signs in isotypic blocks
does: Force invariant sign subspaces from one vanishing weighted trace across representation factors.
use_when: An operator splits into a scalar and a traceless part on each factor but the spectral subspaces are not known to be submodules.
kind: rigidity
field: Lie algebras and entropy rigidity
status: proved
checked: CHECKED by Codex by a pairwise difference formula giving a quantitative margin. The paper's coisotropic reduction and classification inputs are not verified here.
source: [Trace from constant wedge](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Entropy-equality-and-local-symmetry-in-negative-curvature-September-23-2026/build/sections/04-symmetries.tex#L260-L288) · [Three traces, stabilizer and positivity](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Entropy-equality-and-local-symmetry-in-negative-curvature-September-23-2026/build/sections/05-algebra.tex#L541-L718)
found: 2026-12-22
---

## Statement

PROVED · Let finite-dimensional complex modules be filtered by invariant subspaces, with a finite list of simple factors $V$. Let $H=H_c+T$ act semisimply with real nonzero spectrum, where $H_c$ acts by a scalar on each factor and $T$ is traceless there. Suppose $T$ preserves the sign spaces and
$$
\sum_V c_V\operatorname{tr}(T|V_+)=0,\qquad c_V>0 ,
$$
where $V_\pm$ refer to the signs of $H$. Then each factor is pure sign. If the operators arise from fixed algebra elements, on a semisimple module each sign space is a sum of whole isotypic components.

## Why it works

CHECKED · On a factor of dimension $d$, write $\lambda_i$ for the $H$ eigenvalues. Its scalar part equals their mean. With $k$ positive eigenvalues,
$$
\operatorname{tr}(T|V_+)=\frac1d\sum_{\lambda_i>0>\lambda_j}(\lambda_i-\lambda_j).
$$
This is at least $2\eta k(d-k)/d$ if $|\lambda_i|\ge\eta>0$. Thus even a small positive trace bounds the number of mixed pairs with weights $c_V/d$. Isomorphic factors see the same spectrum.

PROVED · The paper gets a scalar condition from preservation of an affine family of forms with fixed nonzero opposite wedge. Its infinitesimal radial multiple must vanish. Evaluating the resulting entropy trace on the lift of the derived part of a reductive stabilizer kills the character. On the dual of the transverse factor, the positive trace becomes the negative of the negative trace on the original. Thus one term contributes once and the other twice, with the same sign.

## Limits

The trace must see every factor with positive weight. Zero spectral values require a convention and may spoil a strict two-way splitting. For a nonsplit extension use the semisimple socle or associated factors. Their invariance alone does not split the extension.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED · In a finite representation truncation try a signed generator whose derived trace is constrained by a Ward identity. Test the defining SU(2) doublet with weights $1,-1$. Its positive trace is 1, so a zero identity with positive coefficients cannot include it. No suitable identity known here.
