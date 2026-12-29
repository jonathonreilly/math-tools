---
name: From isotropic nilpotence to arbitrary cubic products
does: Kill arbitrary long products of odd cubics using a symplectic subspace chosen separately for each evaluation.
use_when: A power relation is known only for contractions on isotropic inputs and the coefficient algebra may contain nilpotents.
kind: algebraic
field: Symplectic tensors and Chow groups
status: proved
checked: Codex checked the compound matrix, Lefschetz threshold and finite interpolation argument.
source: https://github.com/openai/math/blob/25d68c071b/preprints/A-high-arity-counterexample-to-Pixton-completeness-in-Chow-September-24-2026/paper.pdf §4 finite color polarization, §5 surface bound and §6 final two lemmas
found: 2026-12-26
---

## Statement

**PROVED** (algebraic implication of §6). Work over $\mathbb Q$. Let $W$ be symplectic, $B$ a supercommutative algebra, $\varphi:W^3\to B_{\rm odd}$ alternating and trilinear. Let $E$ have dimension $m$ and choose even $0\le e\le m/2$. Set $D=\binom m3,\ d=\binom e3$. Suppose $1\le t\le d/2$ and for every isotropic list $w_1,\ldots,w_e$ (its span has zero pairing) and invertible skew $e\times e$ matrix $\gamma$,
\[
 \left(\sum_{I,J}\det(\gamma_{I,J})\varphi(w_I)\varphi(w_J)\right)^t=0,
\]
where $I,J$ range over increasing triples. Then for any single linear $z:E\to W$, all products of $q\ge D-d/2+t$ entries $\varphi(zx,zy,zu)$ with arbitrary $x,y,u\in E$ vanish.

## Why it works

**CHECKED.** Pull the symplectic form back by $z$. The radical plus a lifted Lagrangian in its quotient has dimension at least $m/2$. Choose $E'$ of dimension $e$ there. The third compound of $\gamma$ is invertible and skew, since transpose acts by $(-1)^3$. Hence the hypothesis kills the $t$th power of a nondegenerate bivector $\Omega$ on $F=\bigwedge^3 E'$ under the exterior-algebra map from $\Lambda H$, $H=\bigwedge^3 E$, given by the odd entries. Summing ordered rather than increasing triples only changes a nonzero rational factor.

**CITED + CHECKED.** Symplectic Lefschetz decomposition gives surjectivity of $\Omega^t\wedge-$ onto $\Lambda^k F$ for $k\ge d/2+t$. Every degree-$q$ term in a splitting $H=F\oplus F'$ uses at most $D-d$ complementary slots. Thus it uses at least $d/2+t$ slots of $F$ and belongs to the killed ideal. The degree threshold is independent of the chosen $E'$.

**PROVED — Recovering a tensor.** When the test comes from $k$ odd slots with an explicit sign twist and simultaneous color coinvariants, the two permutation signs cancel. The faithful model embeds the result in $B\otimes\operatorname{Sym}^k(W_{\rm ord}\otimes E)$. The same-map evaluations are therefore degree-$k$ polynomials in $z$. Interpolation on a rational grid recovers coefficients even with nilpotents. Finitely many exceptional base supports can be united without reducing their minimum codimension.

## Limits

In 053 the geometric input for projected small diagonals uses smooth projective connected genus-$b$ curve families with section over a smooth irreducible complex quasi-projective base of dimension $<(b-1)^2-1$, $b\ge5$, and a relative degree-one rational divisor. There $t=25(b-1)^2-1$, modulo classes supported in base codimension at least $b-1$. I did not independently verify the derived Quot obstruction theory or the faithfulness theorem. Different maps on different slots bypass the argument.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED.** No direct use. The fundamental SU(2) alternating form has isotropic dimension one. Its third exterior power vanishes. Enlarging the color space still requires odd cubic coefficients and the power identity.
