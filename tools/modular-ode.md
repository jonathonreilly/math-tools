---
name: Recovering an analytic disk from one modular bound
does: Convert bounded right multiplication by a derivative combination into a factorial growth constraint on a self-adjoint seed.
use_when: A channel supplies a non-Hermitian test while the commutator growth estimate is for a Hermitian observable.
kind: bound
field: Operator algebras and quantum statistical mechanics
status: proved
checked: CHECKED by Codex (solving the strip equation with uniform constants, extending it to polynomial derivatives and checking the two-event tree count). The modular identity and embedded trees are imported.
source: https://hexagonmath.org/2612.07494v1 §3 and Appendix A, growth histories, Gaussian regularization and Hermitian disk
found: 2026-12-27
---

## Statement

PROVED for $p$ of degree at most one. CHECKED extension to any nonzero complex polynomial $p$. Let $\alpha_t$ be a strongly continuous group of $*$-automorphisms of a unital $C^*$ algebra with generator $\delta$. Assume a $\beta$-KMS state, $\beta>0$, with faithful GNS representation, cyclic separating vector $\Omega$ for its von Neumann closure and convention $\sigma_t=\alpha_{-\beta t}$ for modular time. Suppose $Q=Q^\dagger$ belongs to all generator domains. If $B=p(\delta)Q$ satisfies
$$
\|XB\Omega\|\le K\|X\Omega\|\quad\text{for all algebra elements } X
$$
for some finite $K$, then
$$
\limsup_{n\to\infty}(\|\delta^n Q\|/n!)^{1/n}\le 2/\beta .
$$

## Why it works

PROVED. Convolve the real-time orbits of both elements with the same probability density $(4\pi s)^{-1/2}e^{-t^2/(4s)}$ for $s>0$. Real-time state invariance preserves the right bound, hence so does averaging. The smoothed elements are entire and derivatives commute with convolution.

CITED. For an entire element $B_s$ the norm of right multiplication on GNS vectors equals $\|\sigma_{i/2}(B_s)\|=\|\alpha_{-i\beta/2}(B_s)\|$ by the modular identity cited in Appendix A. The right bound extends by density, with bounded strong-star approximation for the closure. Three-lines on scalar norming functionals therefore bounds $G(z)=\alpha_z(B_s)$ by $M=\max(\|B\|,K)$ on $-\beta/2\le\operatorname{Im} z\le0$. The Gaussian gives strip boundedness for each $s$ before interpolation.

CHECKED. Write $F(z)=\alpha_z(Q_s)$. If $p(x)=c+dx$, $d\ne0$, solve $dF'+cF=G$ on straight segments. On the lower half of $|z|\le r<\beta/2$ this gives
$$\|F(z)\|\le e^{|c/d|r}(\|Q\|+rM/|d|).$$
For degree $k>0$ and leading coefficient $p_k$, the system for $(F,\ldots,F^{(k-1)})$ has constant companion matrix $C$ and last input $G/p_k$. The same bound with $\|C\|_\infty$, $\max_{j<k}\|\delta^jQ\|$ and $|p_k|$ replacing $|c/d|,\|Q\|,|d|$ is uniform in $s$. Degree zero is direct. Reflect **$F$** by $F(\bar z)^*=F(z)$, then apply Cauchy on the full disk. Send $s$ to zero for each fixed derivative first, take roots and let $r$ increase to $\beta/2$.

PROVED application. For the infinite square-lattice transverse Ising interaction $-g\sum X+J\sum ZZ$ on nearest neighbours, $g,J>0$, the commutator in the string basis $I,X,iY,Z$ has nonnegative entries. From $X$ at the root, grow each tree edge with $ZZ$ and activate the new child with $-gX$ before its descendants. Sibling growth toggles the parent between $X$ and $iY$, so every legal order gives the same final string. CITED embedded trees from Bouch have arbitrarily large $n$ edges with product of descendant edge counts $w_e$ (including the edge itself) at most $(4^{21})^n$. The two ordered events per edge give subtree sizes $2w_e,2w_e-1$, hence $(2n)!/\prod_e(2w_e)(2w_e-1)$ histories by recursive shuffling. Each contributes $(4gJ)^n$. A single string coefficient bounds the operator norm from below by normalized trace duality. This gives a limiting root at least $\sqrt{gJ}/4^{21}$, also for $Z$ after one extra activation. It precludes the right bound if this exceeds $2/\beta$.

## Limits

CHECKED. A one-sided bound on $B$ gives no adjoint bound automatically. Hermiticity is used after solving the equation. A finite matrix generator has zero limiting factorial root, so the growth obstruction needs infinite volume or uniform estimates to arbitrarily high order. Neither the embedded-tree construction nor the paper's low-temperature phase hypotheses were independently verified.

## Tried on

- Yang–Mills (2026-12-27). ARGUED, no direct use for a low-energy gap. As a test of a proposed local channel factor, check signs of the first two competing commutator histories in a gauge-invariant basis. Cancellations would block this particular growth lower bound. High-frequency growth does not exclude near-zero energies.
- Yang-Mills mass gap (2026-12-29), row 2756, gpt-6.3-astra max, four sessions, author only, not checked. Worked out on the Wilson field, one trial. Composed the identities first and estimated all adjoint words on a fixed low band, collecting the scalar error before summing. Outcome: PROVED (7)–(12) and (2). Summing scalar errors separately gives a volume loss in §3.3. The polynomial rank test on the last card is not used. Numbers in brackets are equations of the [write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-toolkit-chains.md).
