---
name: Routing repeated matrix blocks by affine lines
does: Separate a conserved state from the main action in a polynomial family without raising correction ranks.
use_when: A long matrix product preserves a label except on low-rank corrections.
kind: algebraic
field: Arithmetic tensor geometry
status: proved
checked: Codex checked padding, endpoint factors and telescoping of exponents over an arbitrary field.
source: "[Repeated blocks lemma](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-conjectures-of-Leopoldt-and-Gross-Kuzmin-December-11-2026/build/main.tex#L2361-L2418) · [Diagonal changes and interpolation](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-conjectures-of-Leopoldt-and-Gross-Kuzmin-December-11-2026/build/main.tex#L2464-L2505)"
found: 2026-12-26
---

## Statement

PROVED construction. Consider a length-$n$ matrix product between arbitrary endpoint maps. Every internal state is indexed by an active label ($A$ choices), a passive label ($I$ choices) and an auxiliary coordinate ($H$ choices). Each step is the sum of arbitrary blocks on the auxiliary space depending only on the active label, preserving both labels, and a correction of rank $\le r_j$. Step matrices may also be indexed by external letters. Choose $1\le S\le A$, $L=\lceil A/S\rceil$, $J=L+n(S-1)$. The resulting input-output array is the value at zero of a polynomial array which for every nonzero parameter has a product realization with main steps $I_{SI}\otimes B_j$ on $(SI)\times(JH)$ state factors and the same rank bounds. Endpoints may change.

## Why it works

CHECKED. Inject active labels into $0\le s<S$, $0\le b<L$. At time $j$ store $(s,y=b+js)$. Pad inclusions by zero, transforming corrections by the new inclusion and old transpose. For a move $y\to y'$ use the block for $s'=y'-y$, $b'=y-(j-1)s'$ if assigned, zero otherwise, for **all** stored $s$ including padded states. Keep $s$ and passive data unchanged and multiply by $x^{(y'-y-s)^2}$. At zero only true lines remain. For $x\ne0$ the identity
$$(y'-y-s)^2=(y'-y)^2+[-2sy'+js^2]-[-2sy+(j-1)s^2]$$
allows diagonal changes $D_j^{-1}M_jD_{j-1}$ with $D_j(s,y)=x^{-2sy+js^2}$. Adjust input by $D_0^{-1}$ and output by $D_n$. Only the position weight remains and corrections retain rank.

## Limits

State overhead is $SJ/A$, which can grow for long products. The changes can be singular at zero. Over an infinite field one can interpolate the $m$th tensor power of a degree-$d$ array from $md+1$ nonzero samples. This helps logarithmic prices, with no conditioning guarantee. I did not verify the arithmetic interpolation theorem.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, untested for a conserved sector of a transfer product. Check one plaquette update. A shared total charge does not make the residual matrix independent of the passive label. Extensive mixing or unbounded change-of-basis norms defeat a uniform bound.
- Tensor network complexity (2026-12-26) · ARGUED, open for lower bounds on repeated-block presentations. Test $nS^2/A$ before using the split.
