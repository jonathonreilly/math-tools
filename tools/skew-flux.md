---
name: Flux certificates with skew cancellation of the highest jet
does: Reduce a differential stability contradiction to a polynomial inequality on lower jets and a signed boundary test.
use_when: The equation determines the trace and commutator of a highest derivative but leaves its symmetric part free.
kind: rigidity
field: One-phase Bernoulli problem
status: proved
checked: CHECKED by Codex for the skew factor, square completion, normal sign and cutoff exponents. The specific universal polynomial certificate is an input here.
source: https://github.com/openai/math/blob/25d68c071b/preprints/The-critical-dimension-for-one-phase-Bernoulli-minimizers-September-24-2026/The-critical-dimension-for-one-phase-Bernoulli-minimizers-September-24-2026.pdf §§3–5, normalized differentiation, boundary parity and §7.1–3
found: 2026-12-22
---

## Statement

**PROVED · Sufficient test.** On a regular Riemannian domain, possibly with excluded singular sets, suppose every smooth test $v$ supported away from those sets satisfies
\[
 \int_{\partial\Omega}H v^2\le\int_\Omega(|\nabla v|^2+c v^2).
\]
Use inward normal $N$. Let $w>0$, $f>0$, $a$ real, $h=w^a\sqrt f$, and $Z$ a smooth vector field on the regular region, smooth up to its regular boundary. Write $F=\nabla f+2af\nabla\log w$. If for every free vector $\ell$
\[
 w^{-2a}\operatorname{div}Z-c f+f|\ell|^2-F\cdot\ell\ge\epsilon>0,\qquad
 N\cdot Z+Hh^2\ge0
\]
(the second condition on the regular boundary), then no nonempty positive-volume region of this kind exists provided there are smooth cutoffs $0\le\xi_j\le1$ with admissible $\xi_jh$, $\xi_j^2 Z$ compactly supported away from the singular sets up to the regular boundary, $\xi_j\to1$ almost everywhere, and
\[
 \int h^2|\nabla\xi_j|^2+
  2|\xi_j|(|h\nabla h|+|Z|)|\nabla\xi_j|\longrightarrow0.
\]

## Why it works

**CHECKED** Set $\ell=F/(2f)$. Completing the square gives $\operatorname{div} Z\ge c h^2+|\nabla h|^2+\epsilon w^{2a}$. Integrate against $\xi_j^2$. The outward flux is $-N\cdot Z\le Hh^2$. Apply stability to $\xi_jh$ and cancel the two energies **before** removing the cutoff. The remaining positive mass is bounded by the stated errors, contradicting Fatou.

**PROVED · Design rule.** In the paper $c=4$, $g$ is a spherical eigenfunction on a link in $S^5$, $T=\nabla^2 g+gI$, $B=\nabla T$, $w=|T|$, $A=T/w$, $X=B/w$, $p=\nabla g$, $a=29/50$. Choose invariant $f$ and equivariant coefficients $U,K,M,P$ in $(A,p,g)$, and set
\[
 G_{lijk}=\delta_{li}U_{jk}+K_{lijk}-K_{iljk},\qquad
 Z_l=w^{2a}(G_{lijk}X_{ijk}+wM_l+P_l).
\]
The highest derivative contributes only $U:\Delta T$ and $K_{lijk}(\nabla_l B_{ijk}-\nabla_i B_{ljk})$ divided by $w$. The former uses $\Delta T=5T$, the latter only sphere curvature. With $q=\nabla\log w=X:A$, the three weight derivatives yield $(2a-1)q,(2a+1)q,2aq$. No uncontrolled symmetric fourth derivative remains. At $g=0$, $p=N$ an eigenvector of $A$. Choosing $U,K$ even in $p$ and $P=0$ there makes $p_lG_{lijk}$ odd under normal reflection. Only the boundary-determined odd-normal components of $B$ survive. Use the [tensor remainder test](tensor-remainder.md) for the resulting polynomial inequalities.

## Limits

**CHECKED** Near interior zeros put $W=w^2+\delta$. If $\Delta W\ge2|B|^2$ and $|\nabla W|^2\le4W|B|^2$, integrating $\Delta W^a$ against a fixed nonnegative cutoff leaves coefficient $a(4a-2)$ on $W^{a-1}|B|^2$. This gives integrability for $1/2<a<1$ when the original tensor is smooth bounded and its zeros stay away from the boundary. The suspended tip error with volume $\sin^4 t$ and $w=w_o/\sin t$ costs $\sin^{2-2a}t$, integrable here. Other singular geometries need new estimates. The explicit multiplier coefficients, cone reduction and existence in dimension seven are outside my checks.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open, worth testing with the tensor bound.** In a covariant differential identity try an antisymmetric multiplier so that $[D_i,D_j]X=[F_{ij},X]$ survives. The first test is a commuting curvature background, where the term vanishes. A pointwise positive lower bound supplied solely by that commutator fails there. An averaged proof would need a quantitative transverse contribution, a lattice replacement for the identities and a physical-scale consumer.
- **ARGUED · Stable Bernstein problems (2026-12-22), untested.** Search the trace and skew parts of a flux before increasing the degree of a test function. Check the boundary sign on the known cones first.
- Yang-Mills mass gap (2026-12-29), row 2756, gpt-6.3-astra max, four sessions, author only, not checked. Worked out on the Wilson field, one trial. Took two Killing derivatives of weighted divergence on adjacent legs, then the bracket of the three recovered relative rotations. Outcome: PROVED (3)–(5). The common rotation disappears at (4) and reappears with the same sign on both legs in (5). Abelian brackets fail there. Numbers in brackets are equations of the [write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-toolkit-chains.md).
