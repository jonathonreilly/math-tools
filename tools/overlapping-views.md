---
name: Affine decomposition by alternating exceptional subspaces
does: Expresses any Boolean function of two inputs by two local polynomials, each affine in the opposite input, given overlapping auxiliary tables.
use_when: Each side has almost the same variables, but an input-dependent exceptional coordinate breaks direct substitution.
kind: algebraic
field: Boolean polynomials
status: proved
checked: CHECKED by Codex by tracking both exceptional subspaces and the sum of their codimensions. No size bound checked.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000031-pke-from-near-linear-goldreich/tex/proof/game.tex#L11-L79 (Two overlapping views).
found: 2026-12-22
---

## Statement

**PROVED** in note 31 for $\pi(x+x')$ with a proof for all separated products. **CHECKED** by linearity for every $H(x,x')$ with values in $\mathbb F_2$. Let $E=\mathbb F_2^K$, $K\ge1$, and let $x,x'\in E$. Take arbitrary tables $Y,Y':E\to E$. Define
\[
 V=(x,(Y_w+\mathbf1_{w=x}(x+x'))_w,Y'),\qquad
 V'=(x',(Y'_w+\mathbf1_{w=x'}(x+x'))_w,Y).
\]
There are scalar polynomials $a,a'$ and vector polynomials $b,b'$ in their respective view coordinates, each component of degree at most $3K$, such that for **every** choice of the tables
\[
 H(x,x')=a(V)+b(V)\cdot x'+a'(V')+b'(V')\cdot x .
\]
All arithmetic is binary. The degree bound refers to the displayed view variables, before substituting their definitions.

## Why it works

**CHECKED.** A linear form splits as
$\lambda(x)=\lambda(x+\sum_wY'_w)+\sum_w\lambda(Y'_w)$.
The first term is linear in either view because the change in the primed table cancels the change from $x$ to $x'$. Each other term is linear on the left and linear on the right except possibly when $x'=w$. This adds at most one dimension to a right exceptional subspace.

Let $I(U)$ be the functions constant on cosets of $U$ and zero on $U$. For $\phi\in I(U)$ and $U^+=U+\langle w\rangle$ one dimension larger, take $\lambda(U)=0$, $\lambda(w)=1$. Then
\[
 \phi(x)=\phi_1(x)+\lambda(x)\phi_2(x)+\phi(w)\lambda(x),\qquad
 \phi_1(x)=\phi(x+\lambda(x)w),\quad
 \phi_2(x)=\phi(x)+\phi(x+w)+\phi(w).
\]
Both new functions belong to $I(U^+)$. The identity follows separately for the two values of $\lambda(x)$.

Induct on $j=\operatorname{codim}U+\operatorname{codim}U'$ for products $\mu\phi(x)\gamma(x')$, $\phi\in I(U)$, $\gamma\in I(U')$. Suppose $\mu$ is degree at most $e$ in the left view off $U^+$ and in the right view off $U'$. Here $U^+$ may also equal $U$, in which case enlarge it by one dimension unless the product is zero. Claim the bound $e+j+K$. The last term in the split is already affine in $x$ with right coefficient of degree at most $e+K$, because $\gamma$ vanishes on the right exception. In the other terms split the linear form as above, absorb one summand at a time into $\mu$, and interchange sides. Degree rises by at most one, the sum of codimensions drops by one, and the new exception on the side to be processed is at most one dimension larger. At codimension zero the corresponding factor vanishes.

Finally expand $H$ into point indicators in $x$ times functions of $x'$. Subtract each factor's value at zero. Terms involving a constant factor are local of degree at most $K$. For the rest take $U=U'=\{0\}$, $\mu=1$ and $j=2K$.

## Limits

**CHECKED.** The tables have exponentially many entries. Polynomial degree here implies no short formula or small number of monomials. The cancellation uses characteristic two and a very specific single exceptional slot. Multiple uncontrolled exceptions can exhaust the induction budget.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, no direct use.** A center-sign description still lacks the two overlapping tables and an exact single exceptional slot. The exponential number of auxiliary coordinates would need an independent bound before any cutoff limit.
- **Communication complexity (2026-12-22) · ARGUED, untested.** Use this as a check on proposed degree lower bounds with overlapping input access. Removing the altered table entries changes the model, so the identity does not imply a short communication protocol.
