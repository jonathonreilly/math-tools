---
name: Coherent diagonal terms in a long perturbed word
does: Make a prescribed trace correlation survive an arbitrarily small perturbation of a repeated unitary.
use_when: Freeness can make all off-diagonal prefix ratios distinct while the diagonal contributions agree.
kind: construction
field: Finite factors
status: proved
checked: Codex checked prefix multiplicities, first-order pairing and group-ring domination by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Relative-generation-and-the-generator-problem-for-finite-factors-September-23-2026/paper.pdf §§2–4, uniform correlation perturbation and relative generation
found: 2026-12-22
---

## Statement

PROVED. Let $P\subset M$ be an irreducible unital inclusion of $\mathrm{II}_1$ factors ($P'\cap M=\mathbb C1$), trace $\tau$. For unitaries $u,z\in M$, $\xi\in M$, $0<\alpha<1/2$, integer $l\ge1$, there are a unitary $u'\in M$ and unitaries $t_0,\ldots,t_l\in P$ such that $W'=t_0\prod_{k=1}^l(u't_k)$ in increasing order satisfies
\[
 \|u'-u\|_2\le\alpha/\sqrt{2l}+1/l,\quad
 |\tau(\xi^*W')-\tfrac\alpha2\tau(\xi^*z)|
 \le \|\xi\|_2\,4\alpha^2/(1-2\alpha)+1/l .
\]
With separable predual the relative generators $\{u:W^*(P,u)=M\}$ form a dense $G_\delta$ for this metric.

## Why it works

CITED Popa independence lets one choose successive free Haar $t_j$ in $P^\omega$ relative to the data in $M^\omega$. In the original word $W$ let $g_j$ precede occurrence $j$ of $u$ and $y=zW^*$. Set $h=(\alpha/l)\sum_j\Im(g_j^{-1}yg_j)$ and $u'=e^{ih}u$. The last free letter makes the conjugates $Y_p=pyp^{-1}$ free Haar over distinct group labels $p$ in the prefix group, giving $\|h\|_2=\alpha/\sqrt{2l}$.

Pull perturbations to the left in order. With $c=\alpha/(2l)$, each linear term is $c(Y_{g_kg_j^{-1}}-Y_{g_kg_j^{-1}}^*)W$. Only the positive diagonal survives pairing against $\xi$, giving $lc\,z$ in that pairing. CHECKED. The free steps $t_0,ut_1,\ldots,ut_{l-1}$ give distinct reduced positive-then-negative words off diagonal. Thus the multiplicities satisfy $\sum n_p^2=l^2+l(l-1)$. In the formal free group on symbols $T_p$ (including the identity label), dominate the absolute degree-$d$ coefficients by those of
\[
 [c\sum_p n_p(T_p+T_p^{-1})]^d .
\]
Ordered terms occur in this expansion before collecting reductions. The degree-one convolution norm is at most $2c\sqrt{2\sum n_p^2}\le2\alpha$. Apply powers to the identity vector and sum from $d=2$. Lift for **fixed** $l$.

For generation, the projection norm of each vector onto $L^2(W^*(P,u))$ is lower semicontinuous by polynomial approximation. At simultaneous continuity points, a missing unitary $z$ gives $\xi=z-E_{W^*(P,u)}z\ne0$. Choose $\alpha<\min(1/4,\|\xi\|_2/32)$ then send $l$ to infinity. The positive correlation contradicts continuity at projection norm zero.

## Limits

One tested correlation is obtained, not norm approximation of $z$. The independence theorem and final corner encoding of generators were not independently checked.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, open as a falsifier for a signed path expansion. Count collisions of distinct transported prefix ratios under the actual trace before attempting the convolution bound. If all ratios coincide the square count is $l^4$, destroying uniformity. Even collision control still needs near-orthogonality of reduced words.
