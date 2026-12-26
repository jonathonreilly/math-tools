---
name: Incremental cost of copying a common tensor index
does: Append a common label and recover a free diagonal on the old sites.
use_when: Several sites already know the same basis index and one more needs it.
kind: algebraic
field: Tensor geometry
status: proved
checked: Codex verified both integer weights, interpolation length and tensor-power limit by hand.
source: "[Flat prices, common-label proposition](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-November-24-2026/build/ew.tex#L38-L117) · [Euclidean price theorem](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-November-24-2026/build/intro.tex#L39-L58)"
found: 2026-12-26
---

## Statement

PROVED. Over a field, write $\Delta_A(d)=\sum_{h<d}\bigotimes_{i\in A}e_h$ with indices starting at zero. At each of $r\ge2$ sites $I$, a finite tensor $T$ has a marked $q$-state index, $q\ge1$. Only equal marked indices occur. Let $T'$ also display this index at a fresh site $z$. Over the algebraic closure, site-local maps followed by two degenerations take
$$T\otimes\Delta_{I\cup\{z\}}(2r(q-1)+1)\ \longrightarrow\ T'\otimes\Delta_I(q).$$
Consequently for any compatible additive log price decreasing under those operations with $H(\Delta_A(d))=\delta(A)\log_2 d$,
$$H(T')-H(T)\le[\delta(I\cup\{z\})-\delta(I)]\log_2 q$$
for nonzero $T$. One old site works too, by a single wire. On Euclidean placements the paper supplies such prices with $\delta(A)=\sqrt{2\pi}\,\mathbb E\max_{x\in A}\langle g,x\rangle$ for standard Gaussian $g$ in the finite span.

## Why it works

CHECKED. Append independent $v_i,g'\in[0,q-1]$ at old sites and $z$. With old label $h$, extract degree $r(q-1)$ from the product of local monomials of degrees $q-1-h+(r-1)v_1$, $q-1-v_i$ for $i>1$, and $g'$. Degree is at most $2r(q-1)$, so the supplied diagonal indexes enough evaluations. The surviving relation is $g'=h+\sum_{i>1}v_i-(r-1)v_1$. Weight by $(g'-h)^2$ using this substitution only in the mixed term, making the weight site-local. Keep weight zero. Now $\sum_{i>1}v_i^2-(r-1)v_1^2=\sum_{i>1}(v_i-v_1)^2$. Keeping zero again recovers an independent diagonal. Integer exponents work in every characteristic. Group $m$ copies first, replacing $q$ by $q^m$, then divide prices by $m$ and pass to the limit.

## Limits

CITED here for the global existence of Euclidean prices and transfer between fields. The argument uses exact support. Small off-diagonal coefficients can acquire negative powers in the degeneration. A zero price increment does not give a bounded norm implementation.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, failed for unrestricted cuts. Copying a shared electric sector would be cheap inside its convex hull. Two fundamental SU(2) legs can couple to spin zero or one. The outer sector alone cannot copy the intermediate channel, and the price ignores the weights.
- Tensor rank of matrix multiplication (2026-12-26) · ARGUED, open. Test a proposed decomposition for repeated indices before charging fresh wires for each reuse.
