---
name: Two-level secants for compatible transfer traces
does: Transport a two-period purity bound across arbitrarily many integer changes of side with a fixed exponential rate.
use_when: One symmetric partition array has positive traces in every direction but multiplicities are uncontrolled.
kind: decay-and-gaps
field: Statistical mechanics and power sums
status: proved
checked: Codex checked the secants and the induction by hand. Lean kernel checked the rational endpoint, restart and volume tests below.
source: https://zenodo.org/records/25653821/files/01_The_Yang_Mills_Mass_Gap.pdf?download=1 (Paper I pp. 7–11, Theorem 1 and equations (1)–(2))
found: 2026-12-26
---

## Statement

PROVED. For \(0<b<1,\ 1/2<m<1,\ n=1-m\) and a probability list \(w\), suppose \(\sum w_i^b\le m^b+n^b\). Then \(\max w_i\ge m\), \(\sum w_i^v\le m^v+n^v\) for \(b<v<1\), and \(\sum w_i^v\ge m^v+n^v\) for \(v>1\).

PROVED application with an explicit parameter test (Paper I pp. 7–11). Let \(Z\) be positive and permutation symmetric on integer four-tuples of lengths at least two. For any fixed other three lengths \(Y\), \(Z(t,Y)=\sum_i\lambda_i(Y)^t\) with the same nonnegative list at all times, finite sums at the required powers and multiplicity counted. Use \(s\ge s_0\ge2\) integers. Write \(Q=1-Z(2s,2s,2s,2s)/Z(s,2s,2s,2s)^2\). Choose \(A,c>0,\ b_*\in(0,1)\) and set
\[
 q_0=1+1/(2s_0),\quad Y_0=A+2c-A/(2s_0+1),\quad b_\pm=b_*\pm1/(4s_0).
\]
Require \(1/2<b_-<b_+<1,\ (1-b_+)Y_0>1,\ e^{-b_-Y_0}<1/20,\ e^{-(1-b_+)Y_0}<1/7\). For \(r=e^{-by},g=e^{-(1-b)y}\) put
\[
 U(b,y)=\frac{(1+rg)(1+r/2)/b+(1+r)yg}{1-g}.
\]
If \(3q_0\max_\pm U(b_\pm,Y_0)\le A\) and \(Q\le 2z/(1+z)^2,\ z=e^{-(A+2c)/2}\), then for all \(Y_j\ge2s\),
\[
 s\log(\lambda_0/\lambda_1)\ge c,\qquad
 \sum_{i>0}(\lambda_i/\lambda_0)^u\le e^{-cu/s}\quad (u\ge\max Y_j).
\]
Order decreasingly, with an infinite gap for rank one.

## Why it works

CHECKED. The moment is at least \((\max w_i)^{b-1}\), forcing the maximum above half. Merge the rest to force it above or equal to \(m\). Every positive \(w_i^{b-1}\) lies outside the open interval between \(m^{b-1},n^{b-1}\). The extended secant of \(x^{(v-1)/(b-1)}\) majorizes for \(b<v<1\), minorizes with negative slope for \(v>1\). Average with weights \(w_i\).

Use \(F=\log Z,\ \ell(y)=\log(1+e^{-y}),\ d_b(y)=\ell(by)/b-\ell(y)\). At \(t=bL\), \(F(t)/b-F(L)\le d_b(y)\) is the moment hypothesis for \(w_i=\lambda_i^L/Z(L)\), \(m=1/(1+e^{-y})\). Raise \(t\) at fixed \(y\) or raise \(L\) by factor \(q>1\) at fixed \(t\) and replace \(y\) by \(qy\). Start at \(L=2s,t=s,y=A+2c\), then round \(b_*L\) to nearest integer, ties upward.

At stage \(L\) the sides are \(\min(L,Y_j)\). Increasing a growing side by one with \(q=1+1/L\) gives a new left side at most \(q\ell(by)/b-\ell(qy)\), by symmetry at the longer time and power-sum monotonicity at the shorter. Concavity in \(q\) and convexity of \(d_b\) in \(y\) make the required decrease of \(y\) at most
\[
 \frac1L\frac{\ell(by)/b+y/(1+e^y)}{1/(1+e^{by})-1/(1+e^y)}
 \le U(b,y)/L .
\]
Use \((1+r)\log(1+r)\le r+r^2/2\). The displayed range gives \(d_b''>0\). \(U\) decreases in \(y\) there and is convex in \(b\) by expanding \(1/(1-g)\). Charge \(A/[3(L+1)]\) per side. Raising both time endpoints as above restores \(y\ge A+c(L+1)/s\). At the final length the maximum weight controls the whole tail.

## Limits

ARGUED. No shape-dependent normalization is allowed. The trace conclusion starts at the longest side. The integer schedule below also supplies a direct return to the full cubic defect. The tests in the other source rows were not replayed.

## Tried on

- Yang–Mills (2026-12-26). CHECKED by hand with kernel-checked rational subclaims. The following is a sufficient condition for the full cubic bound, derived here. For a fixed row and a single bare action on all rectangles, assume \(s\) is an integer at least the given minimum and the one directional loss \(Q\) in the statement is at most the listed value. Then \(16\log Z(D,D,D,D)-\log Z(2D,2D,2D,2D)<1/100\).

| minimum \(s\) | maximum \(Q\) | \(D\) | intermediate side \(H\) |
|---:|---:|---:|---:|
| 128 | \(1/72\) | \(3s\) | \(\lceil 3D/2\rceil\) |
| 512 | .0607 | \(64s\) | \(7D/4\) |
| 512 | .062 | \(256s\) | \(7D/4\) |

**CHECKED · Restarting the exponent.** A constant allowance for side changes leaves large slack once the exponent grows. At the start \(L_i\) of a leg let the guaranteed exponent be \(y_i>A_i>0\), so at \(L\ge L_i\) in that leg we can keep
\[
 y(L)=A_i+(y_i-A_i)L/L_i .
\]
Use the same rounding fraction throughout. The preceding uniform test applies with \(2s_0\) replaced by a lower bound \(l_i\) on \(L_i\), \(A\) by \(A_i\), \(Y_0\) by \(y_i-A_i/(l_i+1)\), and \(b_\pm=b_*\pm 1/(2l_i)\). This simply repeats the one-side step since \(q(y(L)-A_i/(L+1))=y(L+1)\). It does not require a fresh half-time trace. At \(L_{i+1}=2L_i\) update \(y_{i+1}=2y_i-A_i\). Already frozen spatial sides stay frozen. The rounded time at the common endpoint is identical for the two legs.

For the first row take the paper's \(A=5.71,c=2.10,b_*=.62\) without restarts. For the other rows use \(b_*=.568,\ L_0=2s,\ l_0=1024,\ l_{i+1}=2l_i\). The following lists give the successive charges, with the final leg starting at \(L_i=D\).

| loss | initial \(y_0\) | \(10000A_i\) in order |
|---:|---:|---|
| .0607 | 6.860 | 67854, 67407, 66403, 64217, 60261, 55552 |
| .062 | 6.817 | 68087, 67990, 67822, 67440, 66533, 64513, 60743, 55980 |

**CHECKED · Returning to cubes.** In two passes take \((r,L)=(D,H),(H,2D)\). For each pass change the four sides from \(r\) to \(L\) in turn. Target each intermediate spatial triple by running the schedule up to the same terminal time \(L\). The proof can continue past a frozen triple by charging unused changes. The rounded time \(t=bL\) is at most \(r\). In the first row use \(H/D\le3/2+1/(3\cdot128)\) and \(2D/H\le4/3\). In the other rows use \(L/r\le7/4\). The endpoint checks give \(by(L)>9\) on both passes of the first row and \(by(L)>17/2\) on both passes of the others.

For the relative heat sum \(W(v)=Z(v)/\lambda_0^v\) of the fixed spatial triple,
\[
 \log W(r)\le\log W(t)\le b[d_b(y)+\log W(L)]\le\ell(by)<\epsilon ,
\]
where \(\epsilon=1/8000\) for the first row and \(1/4800\) otherwise. The penultimate inequality uses the maximum-weight bound at \(L\). After \(j\) axes have changed the next drop in log partition function per site is at most \(\epsilon/(r^{4-j}L^j)\). Subtract the common ground energy and discard the nonnegative terminal relative trace. Thus, with \(S(x)=1+x+x^2+x^3\), telescoping and multiplying by \(16D^4\) costs at most
\[
 16\epsilon\left[S(D/H)+(D/H)^4 S(H/(2D))\right]<1/100 .
\]
The first row uses \(S(H/(2D))\le4\). This accounting retains the volumes of the longer sides.

CHECKED scope. [Rows.lean](../work/Rows.lean) and [its log](../work/rows-complete.log) verify the first row's endpoint tests and a coarser non-restarted version. [Restart.lean](../work/Restart.lean) and [its log](../work/restart.log) check all restarted endpoints, the last-leg time fractions, exponent margins and final rational costs. For \(x\ge0\), Taylor polynomials of \(e^{-x}\) at zero of even and odd degree bound it above and below by the signed remainder. Use degrees 24 or 26 for \(r,g\) in the increasing expression for \(U\), 25 for a lower bound on \(z\) in the increasing initial threshold and 44 for the final exponential upper bounds. Taylor's theorem and the analytic trace comparison are hand arguments.

CHECKED. For an even-only array halve all lengths and square every transfer eigenvalue. Require even \(s\) and twice the listed minimum. Directional log cost at most \(1/16\) implies \(Q\le1-e^{-1/16}<.0607\) by degree 5, so even \(s\ge1024\) allows \(D=64s\). The earlier library conclusion for directional cost at \(256s\) also follows by continuing the final leg for both passes at that larger size. The last directional log cost is at most the full cubic cost since every axis drop is nonnegative.

ARGUED. A fixed size multiplier preserves a bounded physical scale provided the parent period accommodates the new box. The transfer inequalities apply equally to abelian lists, so a discriminator is required upstream. No Wilson entrance was proved.
