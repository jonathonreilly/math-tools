---
name: One-sided smoothing for alternating martingale steps
does: Turn complementary one-sided curvature into a fourth-power lower bound on the approximation error of an alternating process.
use_when: A separately concave cost is flat in a different variable on each side of an interface.
kind: bound
field: Quantum information
status: proved
checked: CHECKED the local Hessian absorption, the support collar, the stopping argument and the exponent by hand. Did not check the full extension to starts off the interface.
source: https://github.com/diegoxfx/quantum-spin-preprints/blob/aa09278d736df9a3bc8766fed7d20906d8c2c20f/papers/locc-fourth-power/locc-fourth-power.pdf Lemma 5.1 and §5.1, pp. 9–11
found: 2026-12-28
---

## Statement

PROVED (local argument in abstract form). Work on a compact convex product in two Euclidean blocks. Let $H$ be continuous and separately concave with continuous block Hessians near an interior point $z_*$. Let $F$ be $C^2$ there with $F(z_*)=0$. Write $K_i=-\nabla_i^2 H$. In a neighborhood require
\[
 K_1\succeq c F I\quad(F\ge0),\qquad K_2\succeq c(-F)I\quad(F\le0)
\]
for $c>0$, and $K_i+\nabla_iF\nabla_iF^\top$ positive definite at $z_*$ for both blocks. There is a continuous nonnegative $B$, supported in that neighborhood and positive at $z_*$, with approximants $B_{i,\tau}$ for all sufficiently small $\tau>0$ such that
\[
 \|B_{i,\tau}-B\|_\infty\le2\tau,\qquad
 B_{i,\tau}-C\tau^{-2}H\ \text{is convex in block }i .
\]
For a martingale in the product started at $z_*$ changing only one predictably chosen block per step, freeze after almost surely finite duration $N$. Suppose $\mathbb E B(Z_N)$ and $H(z_*)-\mathbb E H(Z_N)$ are each at most $A\sqrt\varepsilon$ with fixed $A>0$. Then $N\le n$ almost surely implies $\varepsilon\ge c'/(1+n)^4$. For sufficiently small positive $\varepsilon$ the probability of $N>c''\varepsilon^{-1/4}$ is bounded below by a positive constant. Constants depend on the local data and $A$.

## Why it works

PROVED. Take $M=2L$ sufficiently large. At $z_*$, then on a smaller ball by continuity, for $|b|\le1$ both matrices
$-2I+2L\nabla_i F\nabla_i F^\top+(2LF-b)\nabla_i^2F+MK_i$
are positive semidefinite. Shrink until $|F|\le1/(4L)$. Choose $\rho$ below half the radius, and extend
$B=(\rho^2-\|z-z_*\|^2+LF^2-|F|)_+$
by zero. A collar of the boundary has strictly negative argument. For block one replace $|F|$ by the average of $|F-\tau x|$ for a smooth probability density supported in $[1,2]$. Use $|F+\tau x|$ for block two. The averaged function $g(F)$ has $|g'|\le1$ and $0\le g''\le C_0/\tau$. Its second derivative lives where the active $K_i\succeq c\tau I$. Choose $b=g'$ and absorb $g''\nabla_i F\nabla_i F^\top$ in $(C/\tau^2-M)K_i$. Taking the maximum with $-C\tau^{-2}H$ preserves convexity. The collar gives a global extension along block segments.

CHECKED. Conditional Jensen pays $4\tau$ at each step for changing tests. Separate concavity bounds the total loss of $H$ up to depth $m$ by its terminal loss. Hence
\[
 B(z_*)\le A\sqrt\varepsilon + \|B\|_\infty\Pr(N>m)
               +4m\tau+CA\tau^{-2}\sqrt\varepsilon .
\]
Choose $\tau=\eta/(m+1)$ with $4\eta<B(z_*)/4$. Take $m=n$ for the deterministic bound or $m=\lfloor c''\varepsilon^{-1/4}\rfloor$ with small $c''$ for the tail.

## Limits

ARGUED. The wrong smoothing direction may concentrate curvature where $K_i$ vanishes. If both blocks change together Jensen in one block is insufficient. The initial bump and two terminal estimates require their own proofs. The paper also transports the test along flat segments and takes perspectives for unnormalized effects.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · Test whether an alternating block exposure has a separately concave quantity with complementary curvature. A move changing both halves of a shared plaquette at once defeats the argument. No direct route to an upper bound on the Wilson defect seen. Untested.
- Round complexity of local quantum measurements (2026-12-28). ARGUED · Compute the two active Hessians on the contact set of a proposed optimal cost. An additional tangential null direction kills this bump. Open for other targets.
