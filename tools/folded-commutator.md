---
name: Commutator coefficient from three folded passes
does: Recover the second-order difference of two gate-folding extrapolations by counting reversed visits.
use_when: Two protocols visit the same noisy gates in different orders and first-order corrections agree.
kind: local-to-global
field: Quantum error mitigation
status: proved
checked: Codex counted the four orientations for general odd fold, checked the Richardson sign, pair locality and the trace obstruction. Lean checked the scalar count identity in work/Checks.lean.
source: https://arxiv.org/pdf/2612.41114v1 §§II–III, (9)–(11), (21)–(23), Appendix A.2–3, (A9)–(A15)
found: 2026-12-26
---

## Statement

PROVED. Let a finite ideal circuit consist of invertible unitary channels in chronological order $1,\ldots,m$ with prefix $U_a$ and $U_0=I$. Each visit to gate $a$ or its inverse has the same analytic post-channel $I+pL_a+O(p^2)$, trace preserving and local on its support, with no history dependence. For odd $s$ fold either each gate separately (local) or the whole circuit (global), alternating forward and backward starting forward. Set
\[
A_a=U_a^{-1}L_a U_a,\quad B_a=U_{a-1}^{-1}L_a U_{a-1},\qquad Q_a=A_a+B_a.
\]
For initial density $\rho$ and observable $O$ write $\ell(X)=\operatorname{Tr}(O U_m X(\rho))$. Take a linear combination of fold outputs with weights summing to one and zero first and second moments in $s$. Then global minus local has zero constant and linear coefficients, and quadratic coefficient
\[
q=-\tfrac18\sum_{a<b}\ell(Q_aQ_b-Q_bQ_a)
=\tfrac18[p^2](\langle O\rangle_{\rm loc,3}-\langle O\rangle_{\rm glob,3}).
\]
For $O=N^{-1}\sum_{x=1}^N o_x$, $\|o_x\|\le h$, $\|Q_a\|_\diamond\le g$, let $v$ bound the number of distinct original gate indices in the union of the two three-pass backward cones for each $o_x$. Then $|q|\le hg^2v(v-1)/8$.

## Why it works

CHECKED. Write $s=2l+1$. For $a<b$ a visit to $b$ before one to $a$ reverses a product. For two forward visits there are $\binom{l+1}{2}$ such pairs. Two backwards visits contribute $\binom l2+l$ including the same pass. In either mixed orientation the count is $1+\cdots+l$. Thus each of the four brackets gets $(s^2-1)/8$. [Lean](../work/2026-12-25/b14/Checks.lean) verifies $8(1+\cdots+l)+1=(2l+1)^2$ in the theorem `visits`. The ordered visit counts and channel manipulations are by hand. Richardson sends the common multiplier to $-1/8$. Same-gate histories agree. For support, give each gate its own parameter and differentiate the three-pass difference. Trace preservation removes outside gates. Each remaining bracket costs at most $2hg^2$ before the $1/8$ factor and there are at most $\binom v2$ pairs per term.

## Limits

Use folded cones, since inverse visits spread support. Fixed depth and bounded local geometry suffice for an intensive bound. Growing depth, an extensive sum or higher orders require new estimates. The benchmark simulations were not replayed.

## Tried on

- Yang–Mills mass gap (2026-12-26) — CHECKED, direct pressure transfer failed. An unweighted matrix trace kills a lone commutator by cyclicity, even for SU(2). With two exactly self-adjoint blocks a four-letter contrast survives, $\operatorname{Tr}(A^2B^2-ABAB)=\|AB-BA\|_{\rm HS}^2/2$. ARGUED. Before using this variant, test the sign against the actual gluing and whether the bracket vanishes for the weak abelian control. Two noncommuting update operators can occur even with abelian link variables.
