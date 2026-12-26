---
name: Transporting a wall class by reversing two cuts
does: Pass nonvanishing of a compactly supported boundary class through a crossing with no transversality or isolated intersection assumption.
use_when: Walls are circles but their intersections can contain continua.
kind: local-to-global
field: Continuum theory and Čech cohomology
status: proved
checked: Codex by hand, the arc exactness argument and mod-two exchange contradiction
source: https://hexagonmath.org/2612.08155v1 §4 wall classes and band lemma, §6 two cuts and crossing, §7 exchange, appendix on exactness
found: 2026-12-26
---

## Statement

PROVED. Let $X$ be a nondegenerate compact metric space in which every equidistance set of distinct sites is a circle. For an ordered pair $t=(a,b)$, put $f_t=d(\cdot,a)-d(\cdot,b)$, $K_t=\{f_t=0\}$. In open $D\subset X$ let $e_D(t,x)$ be the image under the compactly supported Mayer–Vietoris boundary for $f_t\le0,f_t\ge0$ in $D$ of the degree-one generator on the component of $K_t\cap D$ containing $x$, extended by zero. Use Čech cohomology over $\mathbb F_2$.

If an arc $J$ in one such component goes from $f_r<0$ to $f_r>0$, with $J\cap K_r$ contained in a single component $C'$ of $D\cap K_r$, then for $x$ in the first component and $z\in C'$, $e_D(t,x)=m e_D(r,z)$ for one $m\in\mathbb F_2$. In particular a nonzero source forces equality.

## Why it works

CHECKED. The whole intersection on the arc is compact and relatively open in the double wall. Take its indicator. Cutting the arc first at $r$ gives the generator of the open arc. Indeed a decomposition of the indicator as a difference of locally constant functions on the closed sign pieces, vanishing at their respective endpoints, would glue after adding 1 on one piece to a locally constant function on the interval with different endpoint values. In the reverse order the first boundary is supported in $C'$, hence is a scalar multiple of its generator. PROVED in the appendix, iterated boundaries agree in characteristic two. This proves the transport.

PROVED application. After a sweep and normalization, vanishing of top cohomology would supply a locally constant binary index on distinct ordered observer pairs that changes under interchange. CHECKED. On a triod move the first observer to the empty arm, the second to the first arm and the first to the second, contradicting constancy.

## Limits

The crossing only transports nonzero classes in one direction. I did not rebuild the two-cut cochain formalism, coherence of the sweep, exceptional-set grid argument or sphere recognition.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use seen. A mod-two obstruction to exchange does not estimate the weight of swapped configurations.
- Higher-dimensional sphere midset problem (2026-12-26) · ARGUED. A replacement for a sign-changing arc would have to carry a nonzero supported boundary in the appropriate dimension.
