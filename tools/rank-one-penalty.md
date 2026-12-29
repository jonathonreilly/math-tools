---
name: A determinant budget for two rank-one perturbations
does: Lower-bound the norm of a sum even when each Hermitian part has a negative direction.
use_when: Two positive two-by-two matrices are corrected by unrelated rank-one terms and their costs can be charged separately.
kind: bound
field: Matrix analysis
status: proved
checked: CHECKED the unitary reduction, scalar maximization and two-matrix combination by hand. Other cases of the protocol and interval certificate not checked.
source: https://github.com/diegoxfx/quantum-spin-preprints/blob/aa09278d736df9a3bc8766fed7d20906d8c2c20f/papers/bell-ranks/bell-ranks.pdf Lemma 9.1, pp. 20–21
found: 2026-12-28
---

## Statement

PROVED. For $G$ Hermitian positive definite of size two, column $v$ and row $L$, put $M=G-vL,\ b=\det G/(1+v^*G^{-1}v)$ and $s^2=\|L\|^4/(LG^{-1}L^*)$ (zero at $L=0$). If $r\ge d$ are the eigenvalues of $(M+M^*)/2$, then $r>0$ and $2b\le r(\sqrt{d^2+s^2}+d)$. For any two triples,
$\|M_1+M_2\|_F^2+s_1^2+s_2^2\ge8\sqrt{b_1b_2}$.

## Why it works

CHECKED. For nonzero $L$ rotate to $(\ell,0)$, $\ell>0$. Write $G_{22}=t,G_{12}=z,G_{11}=h+|z|^2/t$, $w$ the upper off-diagonal of the Hermitian part, $p=|z-w|^2/t$. Then $s^2=\ell^2h$, $r\ge t>0$. With $D=-rd,\ K=ht,\ \alpha=v^*G^{-1}v$ completion of the square gives
$\alpha s^2\ge4hp+(h+D/t-p)^2$
using the real part of $\ell v_1-z\ell v_2/t$. Multiply by $t^2$, minimize over $tp\ge0$ and put $a=s^2r^2$ to get $\alpha a\ge4KD+(K-D)_+^2$. Hence $b\le Ka/(a+4KD+(K-D)_+^2)$, maximized at $K=\sqrt{D^2+a}$ with value $(\sqrt{D^2+a}-D)/2$. Zero row follows by determinants. For the sum take Hermitian parts, bound their trace product below by $r_1d_2+r_2d_1$ using the rank-one top projections, and drop $(r_1-\sqrt{d_2^2+s_2^2})^2$ and its swap. Apply AM–GM and the first bound.

## Limits

ARGUED. The penalty is essential. With G the identity, rank-one subtractions twice the complementary coordinate projections make the sum zero.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · No current use. A fundamental SU(2) block has the right size but reducing the Wilson transfer to two such rank-one perturbations is unjustified.
