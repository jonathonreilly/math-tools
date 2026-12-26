---
name: Uniform completion through a scattering range
does: Bound the effect of an arbitrary real core replacement by leverage scores on surviving sites.
use_when: An interior Schur inverse may be enormous but the exterior is damped and the scattering matrix is unitary.
kind: bound
field: Random Schrödinger operators
status: proved
checked: Rebuilt the rank factorization, conjugate projection and row estimates and tested a single resonant core (Codex, by hand)
source: OpenAI 261 [§6, core completion lemma](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Absolutely-Continuous-Spectrum-for-Weak-Disorder-Anderson-Models-in-Dimensions-at-Least-Three-September-23-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED. CHECKED finite form. Let $M$ be finite real symmetric on $B\sqcup R,\ R\ne\varnothing$. Put $g=(M-itD)^{-1}$ with $t>0,\ D=\operatorname{diag}(p)>0$, absorbing any real shift into $M$. Set $S=I+2it D^{1/2}g D^{1/2}$. Replace the core $B$-diagonal by arbitrary real values, removing its damping. Assume the new real core principal block invertible. Eliminate it and form $g',S'$ on $R$ with the original exterior damping. With $\Pi$ the orthogonal projection onto ${\rm ran}\,S_{RB}$, $\ell_i=\Pi_{ii}$, and $\Delta=S'-S_{RR}$,

$$
 \Delta=\Pi\Delta\bar\Pi,\quad \|\Delta\|\le2,\quad
 |\Delta_{ij}|\le2\sqrt{\ell_i\ell_j},\quad
 \sum_j|\Delta_{ij}|^2\le4\ell_i,\quad
 \|\Delta\|_{\rm HS}^2\le4|B|.
$$

In particular $|g'_{ij}-g_{ij}|\le\sqrt{\ell_i\ell_j}/(t\sqrt{p_i p_j})$.

## Why it works

CHECKED. The imaginary part identity ${\rm Im}\,g=tgDg^*$ makes both scattering matrices unitary. The old principal block is a contraction. The inverse identity for a core change $V$ gives $-g_{RB}(I+Vg_{BB})^{-1}Vg_{BR}$ on the survivor block. The new inverse exists by real Schur elimination and exterior damping. Hence the change acts through the cross range regardless of the intermediate inverse norm. Transpose symmetry forces the conjugate projection on the right. The bounds follow from $\Delta\Delta^*\preceq4\Pi$ and rank.

CHECKED extension for a fourth trace. On a finite-dimensional Hilbert space let $L=L^*$, let the orthogonal projections $E_w$ sum to identity, and put $A_w=L E_w L$. Let $P_w$ project onto the range of $L E_w$. Put $J=\sum_w\|E_w L^2 E_w\|_{\rm HS}^2$. Then

$$
 J\le\operatorname{Tr}L^4\le\left\|\sum_w P_w\right\| J.
$$

Indeed $J=\sum_w\|A_w\|_{\rm HS}^2$ by cyclicity. The lower bound drops nonnegative cross traces. Apply the row map $(u_w)\mapsto\sum P_wu_w$ to $(A_w x)_w$ and sum its squared bound on an orthonormal basis. Its squared norm is $\|\sum P_w\|$. This is my use of the range idea. The paper proves the core-completion estimate above.

## Limits

CHECKED. With $t=1,D=I$, old diagonals zero and off-diagonal $a>0$, take the first site as core. The cross amplitude tends to zero as $a\downarrow0$. Completing the core at real value $a^2$ leaves exterior Schur entry $-1-i$, while the old exterior inverse tends to $i$. The change stays of order one. Leverage is one for every $a>0$. A fixed positive regularization misses this. I did not verify the paper's spatial control of all weak directions.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, open and worth testing on a finite boundary matrix. Apply a Cayley transform to a real symmetric truncation of a transfer or Gram problem and isolate a troublesome core. Compute the diagonal of the full cross-range projection before bounding any denominator. A localized exterior direction, or ${\rm rank}(S_{RB})/|R|$ larger than the desired leverage scale, kills a uniform argument. One still needs a comparison to the physical trace and a truncation error.
  CHECKED on the [stochastic test family](../coverage/openai.md). For the exterior square of a positive stochastic matrix the range estimate gives a vanishing loss even where the entrywise absolute cycle sum stays large. For Wilson slabs try bounding the product of the overlap norm and $J$, relative to the squared partition function. A common dense range for every label makes the norm cost the full label count.
- Mobility edges in three dimensions (2026-12-22). ARGUED, open here. Seek a uniform bound for the projection onto the incident channels of rare resonant inclusions over a proposed conducting interval. Even one strongly concentrated singular direction with tiny singular value can break an argument using the total transmitted weight alone.
