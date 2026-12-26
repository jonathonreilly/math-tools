---
name: Convergent sequences preserve an inclusion obstruction
does: Convert failure of a relative tensor norm identity into nonconjugacy with equal weak closures and unchanged distance.
use_when: The ambient normalizers preserve an invariant that arbitrary nearby unitaries can change.
kind: counterexample
field: C*-algebras
status: proved
checked: Codex checked preservation of both directed distances, the central projections and tensor witness by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Close-Separable-Cstar-Algebras-Without-Spatial-Conjugacy-October-5-2026/paper.pdf §§2–5, sequence construction and tensor norm test
found: 2026-12-22
---

## Statement

PROVED. Let $L$ be nonzero separable, $D\subset B(L)$ a unital norm-separable C*-algebra with scalar center, $P,Q\subset D$ unital C*-subalgebras with the same identity. On $\bigoplus_\mathbb N L$ set $E(P)=\{(x_n)\in D^\mathbb N:x_n\to p\in P\text{ in norm}\}$ diagonally. Then $E(P),E(Q)$ are unital separable, have identical commutants and have unit-ball Hausdorff distance exactly that of $P,Q$. If for all finite families $p_i\in P,z_i\in D'$ one has
\[
 \|\sum p_i z_i\|=\|\sum p_i\otimes z_i\|_{B(L\otimes L)}
\]
and the identity fails for $Q$, no unitary conjugates $E(P)$ onto $E(Q)$.

## Why it works

CHECKED. Finite coordinates can be copied before replacing the tail by a near-best constant. Constant sequences give the reverse distance. Finite supports force both commutants to be bounded block sequences in $D'$. Central atoms are precisely coordinate projections. A conjugacy permutes them, normalizing $D$ on each coordinate by a unitary $U_n$. Pull back constant $b\in Q$ to obtain $U_n^*bU_n\to p_b\in P$ along the same sequence for every $b$. Both norms pass to the limit since $U_n$ also normalizes $D'$.

PROVED instance. On $K=\ell^2(F_\infty)$ use the tree kernel $t^{d(x,y)}$, $0<t<1$, realized by $\xi_e=\delta_e$, $\xi_x=t\xi_{\rm parent}+\sqrt{1-t^2}\delta_x$ with translation $\pi_t$ on these vectors. Take $L=K^{\otimes2}$, $P_a=C^*(\lambda(g)\otimes\pi_a(g))$, $a=0,t$, where $\pi_0=\lambda$ is left regular. Generate $D$ by the separate leg algebras and all second-leg matrix units. Then $D'=\lambda(F_\infty)'\otimes I$ and the infinite nonidentity conjugacy classes give scalar center. A diagonal change on the second coordinate by $\lambda(x)^*$ separates $P_0$ from $D'$. For $P_t$ pair $m>4/t^2$ generator terms with right translations on the first leg. The product sum has root coefficient $mt$. Absorbing the other representations into the left regular one bounds the tensor sum by $2\sqrt m$ by splitting on first-letter cancellation.

## Limits

The two original inclusions can even be spatially conjugate. Their distance here is at most $2[2(1-\sqrt{1-t^2})+t/(1-t)+t]$ from the single-path estimate, not checked for optimality. Scalar center matters for the coordinate argument.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. This tests whether equality of weak closures identifies a preferred norm algebra. It contains no transfer dynamics or estimate on low energies.
