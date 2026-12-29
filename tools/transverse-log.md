---
name: Removing a zero set by transverse logarithmic energy
does: Pass a flux test through an arbitrary zero set when ellipticity collapses in one direction but the current is transverse.
use_when: A cutoff derivative of order one over the level appears and full logarithmic energy can diverge.
kind: bound
field: Stationary geometric analysis
status: proved
checked: Codex derived the local inequality and tested failure without transversality.
source: OpenAI math [260.03 §§12 and 32, twist across lapse degeneracy](https://github.com/openai/math/blob/25d68c071b/preprints/Spacetime-Penrose-inequalities-enclosing-area-charge-and-rigidity-October-5-2026/paper.pdf) and [260.11 §5, construction of the static base](https://github.com/openai/math/blob/25d68c071b/preprints/Equality-and-rigidity-in-the-spacetime-Penrose-inequality-September-27-2026/paper.pdf)
found: 2026-12-28
---

## Statement

**PROVED** Local estimate extracted from the twist proof. On a relatively compact smooth Riemannian patch let $u,W,e$ be smooth, $0<u_-\le u\le u_+$, $e$ unit, $0\le W\le u^2$, $T=e^\perp$. Let $C$ act as identity on $T$ and by $W/u^2$ along $e$. Assume
\[
 u^{-1}\operatorname{div}(uC\,dW)\le C_0(W+|d_TW|).
\]
Then for each smooth compactly supported $\eta$,
\[
 \sup_{\delta>0}\int u\eta^2\frac{|dW|_C^2}{(W+\delta)^2}
 \le C_1\int u(\eta^2+|d\eta|^2)
\]
with $C_1$ depending only on $C_0$. In particular $d_T\log W$ is locally square integrable on the positive set even up to its interior zeros. For a measurable current $J$ there with $J\perp e$ and $|J|\le C_2(1+|d_T\log W|)$, the local integral of $|J\cdot d\chi(W/\delta)|$ tends to zero on compact subsets. Here $\chi$ is smooth and constant below 1 and above 2.

## Why it works

**CHECKED** Test with $u\eta^2/(W+\delta)$ in the displayed normalized inequality. Integration by parts produces the positive energy and one cutoff term. Use $|d_TW|\le|dW|_C$, $C\le I$ and absorb a quarter of the energy twice. Fatou yields the transverse bound. On $\delta<W<2\delta$, transversality bounds the absolute flux by $C(1+|d_T\log W|^2)$. The band indicator tends to zero everywhere including the zero set. Its volume needs no power law.

**PROVED** In the application $W=u^2-|X|^2$, $e=X/|X|$ near zeros. Skew symmetry in the twist contraction kills the component along $X$. The Killing equation and $|dW|^2\lesssim W$ yield the scalar hypothesis.

## Limits

**CHECKED** Take $u=1$, $W=x_1^2$ on a small box, $e=\partial_1$. The scalar left side is $6W$, but the absolute cutoff flux of $J=e$ per unit transverse area is 2 for a monotone unit transition. The exact projection matters. I did not verify the global stationary reconstruction or all end fluxes.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — Test whether a Ward current is tangent to the degenerating direction of a proposed weight on holonomies. Contract the actual flux with that direction near a central element. A nonzero limiting longitudinal term can have order-one cutoff cost as in the box example. Untested, with no uniform logarithmic energy bound.
