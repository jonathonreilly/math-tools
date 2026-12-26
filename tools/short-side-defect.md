---
name: Short-side defect recursion in four dimensions
does: Controls a dyadic sequence of transfer spectra from one asymmetric box measurement.
use_when: Each axis has a nonnegative spectrum and only the time length is short.
kind: decay-and-gaps
field: Lattice statistical mechanics
status: proved
checked: Codex · Hand derivation for power sums. Lean 4.33.1 checked the finite arithmetic and composition conditional on the scalar rules in work/BoxCertificate.lean.
source: https://github.com/zainkhan20078-spec/yang-mills-mass-gap-attempt/blob/1d284b2a4f3fb6a4ffd0407a2b10fc3101ee3d98/Zain-Khan-Yang-Mills-paper.pdf §6 Lemmas 6.1–2 and Theorem 6.3(i), pp. 7–8
found: 2026-12-26
---

## Statement

**PROVED.** Suppose $Z$ is positive, finite and symmetric in four positive integral lengths and at fixed other sides is a power sum $\sum_i\lambda_i^t$ of nonnegative eigenvalues independent of $t$. Put $x(L)=2\log Z(L,2L,2L,2L)-\log Z(2L,2L,2L,2L)$. Define $h(d)\in[0,1)$ by $(1+h)^2/(1+h^2)=e^d$ for $0\le d<\log2$ and $S(d)=2\log(1+h(d)^2)$. With $d_0=x(L)$, $d_{i+1}=2d_i+S(d_i)$ for $i=0,1,2$, one has $x(2L)\le S(d_3)$ whenever $d_0,\ldots,d_3<\log2$.

**CHECKED here, a separate sufficient test.** Combining the short-side geometry with the two-copy estimate in the library's coupled-purity entry gives the following direct conversion. With $P(L)=e^{-x(L)}$ and $\Phi(D)=16\log Z(D,D,D,D)-\log Z(2D,2D,2D,2D)$,

| Input at the original coupling | Consequence at that same coupling |
|---|---|
| $P(L)\ge0.9879$ | $0\le\Phi(2L)\le1/100$ |
| $P(L)\ge0.97705$ | $0\le\Phi(1024L)\le1/100$ |

## Why it works

**CHECKED.** Write $D_i(B)=2\log Z(B)-\log Z(2_iB)$ where $2_i$ doubles one axis. Normalize the largest weight to one and let $r$ be the remaining sum. Since their squares sum to at most $\min(r,r^2)$, $D_i<\log2$ implies $r<1$ and then $r\le h(D_i)$. Doubling this axis costs at most $S(D_i)$. For another axis $j$, $D_j(2_iB)=2D_j(B)-2D_i(B)+D_i(2_jB)$. Discard $-2D_i(B)$. Thus $d_k$ bounds the short-side defect with $k$ other sides of length $4L$ and $3-k$ of length $2L$. Double the short side last.

**CHECKED conversion.** Work in impurities $u_i(B)=1-P_i(B)$, $P_i(B)=Z(2_iB)/Z(B)^2$. At a fixed scale $s$, call $A_k$ the short-axis impurity on a box of time $s$, with $k$ spatial sides $4s$ and the remaining $3-k$ sides $2s$. Write $B_k$ for the time impurity after doubling time to $2s$. Then
\[
 B_k\le\frac{A_k^2}{2(1-A_k)^2},\qquad
 A_{k+1}\le1-(1-A_k)^2(1-B_k)\quad(0\le k<3).
\]
The first inequality also holds at $k=3$. Indeed normalized weights $p_i$ square and renormalize on doubling. Their new impurity is $2\sum_{i<j}p_i^2p_j^2/(\sum p_i^2)^2$, and $\sum_{i<j}p_i p_j=A_k/2$. For the second inequality double a remaining spatial side. The cross-axis identity above divides the new purity by the square of a purity at most one. After doubling time, the chosen spatial axis and time have equal lengths, so their purities agree. Both upper bounds are increasing in their inputs on the applicable range. Also $A_0(2s)=B_3(s)$.

Telescope all four doubles starting at the cube of side $2s$ to get
\[
 e^{-\Phi(2s)}=(1-B_0)^8(1-B_1)^4(1-B_2)^2(1-B_3)
 \ge 1-(8B_0+4B_1+2B_2+B_3).
\]
Thus a weighted loss $w\le1/101$ suffices by $-\log(1-w)\le w/(1-w)$. At $A_0\le0.0121$ the successive upper bounds for $10^8B_k$ are $7501,30563,126902,548080$, giving $10^8 w\le984144$. Starting at $0.02295$, nine applications of the row of four bounds bring $A_0$ below $0.0121$ and one final application closes the estimate.

**CHECKED in Lean.** The finite certificate [BoxCertificate.lean](../work/2026-12-25/b00/BoxCertificate.lean) checks the rounded bounds by cross multiplication at scale $10^8$ and composes the implications. For scale $s=2^kL$ interpret its predicates $A,B$ as bounds by the last argument divided by $10^8$, and $\mathrm{Pass}(k)$ as $\Phi(2^kL)\le 1/100$. The analytic rules just derived, including the log conversion, are assumptions of its abstract theorem. See axiom report.

**CHECKED sector test.** On an untwisted spatial torus of sides $2L$, let $\Pi$ average over the eight translations by $0$ or $L$ in each direction, assumed unitary and commuting with $T$. This projects onto even momentum parity in all three axes. Set $\rho=T^L/\operatorname{Tr}T^L$, $1-w=\operatorname{Tr}(\Pi\rho)>0$ and $P_0=\operatorname{Tr}(\Pi\rho^2)/(1-w)^2$. Orthogonality and positivity give
\[
 (1-w)^2P_0\le P(L)\le (1-w)^2P_0+w^2.
\]
Indeed the remaining block has trace $w$, hence sum of squared eigenvalues at most $w^2$. The [half-shift](half-shift.md) traces at $L$ and $2L$ evaluate the sector sums. The following sufficient budgets use only the lower bound. Lean checked the two rational products.

| At most $w$ | At least $P_0$ | Sufficient side for $\Phi\le1/100$ |
|---|---|---|
| $0.004$ | $0.996$ | $2L$ |
| $0.007$ | $0.991$ | $1024L$ |

The upper bound can rule out either input target. Even $w=0$ allows two equally weighted parity-even states, with $P_0=1/2$. No bound on odd sectors alone suffices.

## Limits

The paper's numerical fixed point concerns its own log recursion. The two rational conversions are separate calculations here. Its interval and simulated inputs were not checked. Every comparison uses the same action and coupling. The change in physical radius can be large, though it is independent of lattice spacing. These are propagation statements. They give no input purity.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, open.** Test whether an available estimate gives $x$ at one bounded physical time on the required sequence. A bound only on the first excited level fails when many levels contribute. For instance $N$ equal weights $1/N$ above the vacuum give $x=\log(4/(1+1/N))$.
