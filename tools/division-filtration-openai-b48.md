---
name: Betti comparison in a commuting division-algebra basis
does: Obtain one monomial ideal with the same Hilbert function, larger graded Betti numbers and prescribed powers from triangular forms.
use_when: The change of variables uses noncommuting coefficients but the new linear forms commute.
kind: algebraic
field: Commutative algebra
status: proved
checked: Codex · Checked the regularity argument, side of multiplication, pure powers and wedge filtration. Existence of the forms is separate.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Artinian-Lex-Plus-Powers-Betti-Theorem-September-23-2026/paper.pdf §§2–4. Basis criterion in https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Commuting-Division-Coefficient-Forms-and-the-Artinian-Eisenbud-Green-Harris-Conjecture-September-23-2026/paper.pdf §2
found: 2026-12-27
---

## Statement

PROVED · Let $S=F[x_1,\ldots,x_n]$, $k/F$ a field extension, $\Delta$ a finite-dimensional central division algebra over $k$ and $N=\Delta[x_1,\ldots,x_n]$ with central variables. Suppose the $t_i\in N_1$ commute and their monomials form a graded left $\Delta$-basis of $N$. For a homogeneous ideal $I\subset S$ take **least** exponents in all nonzero homogeneous members of $IN$, using any total order within degrees compatible with addition. They form a monomial ideal $M$ in $S$ after renaming the variables. In every degree, $S/M$ and $S/I$ have equal Hilbert functions and $\beta_{p,j}^S(S/I)\le\beta_{p,j}^S(S/M)$, where $\beta$ counts degree-$j$ minimal generators in resolution step $p$.

A sufficient input for both the basis and $x_i^{a_i}\in M$ is a full homogeneous regular sequence $f_i\in I$ of degrees $a_i>0$ and a commutative graded $k$-subalgebra $k[x]\subseteq A\subseteq N$ containing the $t_i$ with homogeneous identities
$$
t_i^{a_i}=c_i f_i+\sum_{\ell<i}B_{i\ell}f_\ell+
             \sum_{\ell>i}C_{i\ell}t_\ell,\qquad c_i\in k^\times,\quad B,C\in A.
$$
Here use lex order on $(\alpha_n,\ldots,\alpha_1)$, smallest first. The papers work over $\mathbb C$ for the construction. CHECKED · The implications with inputs supplied are field independent.

## Why it works

$A$ is finite over $k[x]$ as a submodule of $N$. Modulo all $t_i$ the identities force all $f_i$ to vanish in turn. Thus the $t_i$ are parameters on $N$. The $x_i$ are regular there by freeness. CITED · The Cohen–Macaulay parameter theorem makes the $t_i$ regular, working at the graded maximal ideal. Graded injectivity follows because an element outside that ideal has nonzero constant term. The quotient by right multiplication by the $t_i$ has Hilbert series $\dim_k\Delta$, all in degree zero. Induction gives spanning and counting gives the basis. The last sum in each identity has strictly later exponents by right multiplication, so subtracting it exhibits the prescribed power.

CHECKED · Acting on the right by $y_i\mapsto t_i$ makes $N$ free of rank $m=\dim_k\Delta$ over $T=k[y]$. Tensor a minimal $S$-resolution with $N$. Flatness on the left gives exactness, and positive-degree entries become matrices of the same positive degree over $T$. All Betti numbers multiply by $m$. At each leading position, the coefficient space of $IN$ is a left ideal of $\Delta$, hence zero or full. Right shifts preserve the order. Thus the associated graded quotient is $m$ copies of $T/M_k$. In the degree-$j$ Koszul complex index a coefficient $\alpha$ on wedge $\sigma$ by $\alpha+\mathbf1_\sigma$. This index survives each differential. The graded complex has no larger differential ranks. Cancel $m$ and use field base change.

## Limits

A basis of the finite quotient is insufficient. Matrix coefficients can have intermediate left ideals. CITED by the Betti paper, PROVED by its companion for full regular sequences over $\mathbb C$ of nondecreasing degrees at least two, the existence of triangular forms is the main additional theorem. I did not verify every geometric step in that construction.

## Tried on

- Lex-plus-powers in positive characteristic (2026-12-27) — ARGUED, open as a route. Try supplying only the identities. Check first where powers become inseparable or the coefficient algebra splits. Stabilizing by primitive roots in §5 also requires care.
- Yang–Mills (2026-12-27) — ARGUED, no direct use. Partial coefficient spaces occur already in a matrix block. The two-valued count would discard nontrivial representation multiplicities.
