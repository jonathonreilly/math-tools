---
name: Crossed products after freezing complementary variables
does: Convert ordinary mixing of two kinds of subproducts into contraction against tests that can see one entire list each.
use_when: A noncommutative word has many successive intervals in which one can expose first one color and then the other.
kind: decay-and-gaps
field: Compact group harmonic analysis
status: conditional
checked: CHECKED the fiber reduction, Haar norm, order of integration and conditional Cauchy–Schwarz by hand.
source: https://arxiv.org/pdf/2612.39852v1 §3.2 Lemma 3.5 supplies the filter used in the SU(2) example only. New argument extending LIBRARY line-holonomy (2026-12-22). Schur orthogonality in https://adebray.github.io/lecture_notes/m392c_RT_notes.pdf §§7,9–10.
found: 2026-12-26
---

## Statement

**CHECKED here.** Let $G$ be a compact metrizable group with probability Haar measure and $\rho$ an irreducible unitary representation of dimension $d$. Condition on spectators $S$. Suppose the remaining random data are mutually independent packets $U_1,V_1,\ldots,U_J,V_J$ under each conditional law. The word has the form
$$H=c_0\,Y_1(V_1)X_1(U_1)c_1\cdots Y_J(V_J)X_J(U_J)c_J,$$
where $c_j$ and all packet maps may depend on $S$. Suppose the conditional Haar densities of $X_j,Y_j$ are at most $A_j,B_j$, respectively, with deterministic caps. For arbitrary square-integrable vector tests $a(S,U)$ and $b(S,V)$,
$$\left|\mathbb E\langle a,\rho(H)b\rangle\right|
\le\|a\|_2\|b\|_2\prod_{j=1}^J\min\{1,\sqrt{A_j B_j}/d\}.$$
The tests can read the underlying packets, even when the packet products forget information. The same bound times the two scalar norms bounds the operator norm of a Fourier coefficient weighted by scalar tests.

## Why it works

**CHECKED.** For one pair at Haar set $(Tf)(x)=\int\rho(yx)f(y)\,dy$. The kernel of $TT^*$ is $\chi_\rho(xx'^{-1})I/d$ by conjugation averaging. CITED Schur orthogonality makes this $1/d^2$ times an orthogonal projection, so $\|T\|=1/d$. Taking conditional expectations of the input on the packet product has norm at most one and pulling the output back to the other packet is isometric. The two changes to Haar cost at most $\sqrt{B_j}$ and $\sqrt{A_j}$ by the square roots of the densities. Jensen also gives norm at most one.

Integrate $V_J$ first. What remains of $b$ is a vector function of the earlier $V$'s and $U_J$. Its joint $L^2$ norm loses the last pair's factor by Fubini. Continue backwards, carrying the already exposed $U$'s as parameters. The fixed matrices are unitary throughout. Pair with $a$, then apply Cauchy–Schwarz over $S$. This last step avoids any bound on the worst conditional norm of a test.

**How to produce the packets.** In a word $v_1u_1v_2u_2\cdots v_m u_m$ of independent links make disjoint runs of $2L$ consecutive pairs. In the first $L$ pairs freeze the $u$'s, in the next $L$ freeze the $v$'s. Freeze the unused suffix. The first half gives $Y$, the second $X$. Each half is now an ordinary product of $L$ independent variables with fixed interspersed translations. Estimates for its density can be much better than the individual caps.

## Limits

**CHECKED.** There is no gain at $d=1$. Reversing the packet order to $XY$ for a single pair allows $a=\rho(X)c,\ b=\rho(Y)^{-1}c$ for a fixed unit vector $c$, giving one. Reading both colors can equally destroy contraction. If the conditional packet laws share an unexposed interaction, the successive integrations require a new estimate. The result is a bound on Fourier coefficients. Total variation or density bounds require a summation argument.

## Tried on

- Yang–Mills mass gap (2026-12-26) — CHECKED on a Wilson line conditional on its complement. In [line-holonomy](line-holonomy.md) the required density cap is $11/10$ at $L=4+\lceil16K\rceil$, $K=4+6\beta$. Thus one gains $11/(10d)$ per block, even for tests seeing all alternating links. ARGUED. Try it on two separated boundary observables. Reject the application if an unsplit character of the full word must be estimated by a sum of separate products. The trace norm test in that entry already fails for a matching loop.
- Yang-Mills mass gap (2026-12-29), row 2756, gpt-6.3-astra max, four sessions, author only, not checked. Worked out on the Wilson field, one trial. Used anticorrelated amplitudes on a common erased set, with both first moments and the product moment equal to one. Outcome: PROVED (222)–(225). Both squared costs are controlled by the separated derivative estimate. Independent erasures need not leave the same links free in the two inputs. Numbers in brackets are equations of the [write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-toolkit-chains.md).
