---
name: Seven length intervals for a four-dimensional trace defect
does: Convert curvature of rectangular log traces into a contraction before the small-defect regime.
use_when: Bulk terms cancel under differencing but positivity alone gives no useful first scale.
kind: decay-and-gaps
field: Transfer matrices and discrete convexity
status: conditional
checked: Codex derived this variant. Lean 4.33.1 checked the finite scalar implication Pressure.certificate. No Wilson lower bound is proved.
source: https://arxiv.org/abs/2612.40212 §2.2–2.3 pp. 6–8 for the averaging idea only. New derivation and checks in coverage.md and work/Pressure.lean.
found: 2026-12-26
---

## Statement

CHECKED conditional derivation inspired by the paper. Let $Z$ be positive, finite and symmetric in four integer side lengths at least $n$, with $n\ge14$. Assume $\log Z$ is discretely convex in each length separately and $\log Z/\mathrm{volume}$ is nonincreasing under increasing any one length. These hold for a nonempty positive power sum in each length, with its spectrum fixed as that length varies, by Cauchy–Schwarz and monotonicity of power norms.

Write $Z(d^4)$ for four sides $d$, set $D=2n$ and $\Phi(d)=16\log Z(d^4)-\log Z((2d)^4)$. For $j$ copies of $2D$ among the three fixed sides, put
\[
 F_j(t)=\log Z(t,D^{3-j},(2D)^j),\quad
 F(t)=\sum_{j=0}^3 2^{3-j} F_j(t),\qquad H(t)=2F(t)-F(2t).
\]
Partition $[n,D]$ into seven consecutive intervals with integer ends and lengths at least two. For each $[a,b]$ require
\[
 4W(a,b)\ge H(a),\qquad W(a,b)=F(a)-F(b)+(b-a)(F(b)-F(b-1)).
\]
Then $253\,\Phi(2n)\le64\,\Phi(n)$. All quantities are at one coupling. Any linear term in $F$ cancels.

## Why it works

CHECKED. Put $C(t)=F(t)-2F(t+1)+F(t+2)\ge0$. A triangular count of pairs of nonnegative offsets gives
\[
 W(a,b)=\sum_{t=a}^{b-2}(t-a+1)C(t).
\]
Let $\ell$ be the line through $(2n,F(2n))$ and $(4n,F(4n))$. Set $R(t)=2F(t)-\ell(2t)$ on $[n,2n]$. Convexity gives $R(t)\le H(t)$ with equality at both ends. The last unit slope at $b$ is at most the chord slope. Hence
$R(a)-R(b)\ge2W(a,b)\ge H(a)/2\ge R(a)/2$.
Consequently $128H(2n)\le H(n)$.

Write $A=\log Z(n^4)$, $B_j=\log Z(D^{4-j},(2D)^j)$ for $0\le j\le4$. Then $H(2n)=16B_0-B_4=\Phi(2n)$ by telescoping. By volume monotonicity $F_j(n)\le2^{3+j}A$ and $B_j\ge2^{j-4}B_4$. Keep $B_0$ exact. This gives
\[
 H(n)\le512A-8B_0-\tfrac32B_4=32\Phi(n)+\tfrac32\Phi(2n).
\]
Combining the inequalities yields the constant.

## Limits

This is sufficient only. A linear profile plus a positive constant has zero curvature and fails every test. Lean verifies the sum identity, one interval from chord and slope comparisons, the sevenfold inequality, and the four-axis algebra. It assumes the pointwise inequalities. The trace representation and the analytic arguments are outside that proof. The original paper treats characteristic rectangles of immersed surfaces and makes no claim about this trace test.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, open. Starting from an anchor $\Phi(n)\le S$ uniform in the cutoff, take a fixed number $J$ of successful doublings with $(64/253)^J S\le1/100$. This leaves $2^Jn$ at bounded physical size when $n$ is. First test the seven inequalities at a common coupling on each of these scales. A gapless inverse-cube profile fails and a rank-two family can pass even when the original cube fails. See coverage.md for the calculations and a possible lower bound via sector weights. No implication for actual SU(2) follows until the inequalities are established.
