---
name: Compressing exact orthogonal projections by dual pairings
does: Represent the residual of integer QR by row and column elements whose ambient order shrinks after each pivot.
use_when: A sequence of exact rank-one projection updates creates many rational entries with correlated denominators.
kind: algebraic
field: Exact linear algebra
status: proved
checked: Rank-one update, both order drops and the record-coordinate telescoping by hand (Codex)
source: https://hexagonmath.org/2612.08061v2 §§3.1–3.6 and 4, Algorithm 1 and Lemma 2, pp. 6–12
found: 2026-12-26
---

## Statement

PROVED. Let $A\in\mathbb Z^{m\times n}$ have independent columns, $1\le n\le m$, $|A_{ij}|<2^b$, $b\ge1$ integral. Write $C=[A\mid I_m]$, $P_k$ for orthogonal projection off the first $k$ columns, $\Delta_k$ for their Gram determinant, $\Delta_0=1$, $M=2^{2b+\lceil\log_2(2m)\rceil}$. For every $k$ the entries of $F_k=C^TP_k A/M$ modulo one can be stored as
\[
 (F_k)_{rt}=\langle x_r,y_t\rangle=\sum_i x_{ri}y_{ti}/s_i\pmod1,
 \qquad x_r,y_t\in\bigoplus_i\mathbb Z/s_i,\quad\prod_i s_i=N=M^{n-k}\Delta_k.
\]
Their unique centered representatives lie strictly between $-1/2$ and $1/2$. Starting with rows of $C^TA$ and columns of the identity modulo $M$ in $n$ factors, a pivot outputs an integer orthogonal column and one row of inner products, then restores this invariant.

## Why it works

CHECKED. Put $j=k+1$, $g=N F_k[:,j]$ using centered values. Then $N'=g_j=M^{n-j}\Delta_j$ by the Gram determinant ratio. Divide $g$ by $M^{n-j}$ to obtain $(A^T z_j,z_j)$ with $z_j=\Delta_k P_k A[:,j]$, integral by the adjugate. The update is $F_{k+1}=F_k-gg_{1:n}^T/(NN')$. Append one cyclic coordinate of order $NN'$ using entries $-g_r,g_t$. Both pivot elements now have order exactly $N$. The zero pivot column puts every row in $y_j^\perp$, perfectly paired with the column group modulo $\langle y_j\rangle$. This reduces order from $N^2 N'$ to $NN'$ while preserving the pivot row order. Repeat with sides reversed at the zero row to reach $N'$. Centering is safe by $\|P_k\|\le1$ and $m(2^b-1)^2<M/2$.

PROVED coordinate device. In a common-base component, after unit normalizations and elementary paired shears, the active relation is $\sum u_i/q^{f_i}=0\bmod1$ on moduli $q^{a_i+f_i}$ with both exponent lists strictly increasing. With $f_0=0$ use $z_i$ modulo $q^{a_i+f_{i-1}}$, $z_{r+1}=0$, and $u_i=q^{f_i-f_{i-1}}z_i-z_{i+1}$. This telescopes and is injective by backward substitution. Counting orders gives the full kernel. Transposing the pairing gives the dual map.

## Limits

Keep the full appended modulus even if the correction fractions reduce. The paper claims deterministic $\widetilde O(mn^2 b)$ bit work for the factorizations. I checked the representation, not the batched arithmetic complexity or implementation. Dependent columns require its separate compact variant.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use seen. A discretized Gram matrix may be treated exactly, but a projection on a finite rational span leaves the untested spectrum uncontrolled.
