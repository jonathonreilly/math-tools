---
name: A unit flux whose stress shifts a quadratic constraint
does: Generate both a bounded conserved vector and a divergence-free stress of prescribed trace deficit from one scalar equation.
use_when: An area flux must also supply a tensor that changes the scalar constraint by a fixed constant without changing momentum.
kind: construction
field: Nonlinear potential theory
status: proved
checked: Codex derived the constitutive power from the constraint and matched the two normalizations. No PDE existence proof checked.
source: OpenAI math [260.07 §6, nonlinear electrostatic problem](https://github.com/openai/math/blob/25d68c071b/preprints/The-Penrose-inequality-for-maximal-asymptotically-hyperbolic-initial-data-October-5-2026/paper.pdf) and [260.06 §3, stress law and density convolution](https://github.com/openai/math/blob/25d68c071b/preprints/The-nonmaximal-anti-de-Sitter-Penrose-Inequality-and-original-data-rigidity-October-5-2026/paper.pdf)
found: 2026-12-28
---

## Statement

**PROVED** In Riemannian dimension three let $u\in C^1_{\rm loc}$, $w=|du|$ and
\[
 t(e)=\sqrt{1-e^{3/2}},\quad L(w)=\max_{0\le e\le1}(t(e)+we),\quad
 E=e(w)\nabla u/w ,
\]
using the maximizing $e(w)$ and $E=0$ at $w=0$. Suppose $\operatorname{div}E=0$ weakly. Then $|E|<1$ and the continuous tensor
\[
 \Pi=Lg-du\otimes E^\flat,\qquad \operatorname{div}\Pi=0,\quad
 \Pi>0,\qquad (\operatorname{tr}\Pi)^2-2|\Pi|^2=3
\]
has distributional conservation. Put $P=2\Pi$, $B=P-\frac12(\operatorname{tr}P)g$. Then $B<0$, $\operatorname{div}(B-\operatorname{tr}(B)g)=0$. For any symmetric $K$ such that $K-\operatorname{tr}(K)g\ge0$,
\[
 (\operatorname{tr}(K+B))^2-|K+B|^2
 \ge(\operatorname{tr}K)^2-|K|^2+6 .
\]

## Why it works

**CHECKED** Design the law backwards. The eigenvalues of $\Pi$ are $t,L,L$, so $4tL-t^2=3$. Using $w=-t'$ and $z=t^2$ gives $3z-2ez'=3$. The endpoint $t(1)=0$ forces $z=1-e^{3/2}$. Strict concavity gives $w=3\sqrt e/(4t)$ and $L'=e$. Thus the normalization of 260.06 is obtained by taking $u=-3f/4$, giving $|df|^2=e/(1-e^{3/2})$. The two eigenvalues of $B$ are $-(3-t^2)/(2t)$ and $-t$ (twice). The cross term is $-2P:K\ge0$ since both the full and transverse traces of $K$ are nonpositive.

**PROVED** Convexity gives local minimality of $\int L(|du|)$. Domain variations give stress conservation even at critical points. For smoothing, convolve the contravariant density $\sqrt{\det g}\,P^{ij}$, translating the kernel inward near a face. Only a commutator with continuous Christoffels remains in its divergence.

## Limits

**ARGUED** The flux bound is uniform, the stress can diverge as $e\uparrow1$. Smoothing needs strict margins. The power and trace normalization are specific to three dimensions. A boundary value problem and global flux control are separate inputs.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — A possible block comparison would require a matrix-valued analogue with controlled cross term. Test on commuting fields. The scalar law ignores the gauge bracket, so I see no direct use.
- **ARGUED** Penrose bounds with other cosmological terms (2026-12-28) — Prescribe the required trace deficit and solve the resulting first-order equation. Test concavity before attempting existence.
