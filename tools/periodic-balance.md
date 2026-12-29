---
name: Periodic obstruction for approximately balanced splittings
does: Force a discrete set of attainable heights even for limits of martingale trees of unbounded depth.
use_when: On exact balance the allowed directions wind around a square and lift one circuit to one unit of height.
kind: rigidity
field: Convexity and quantum information
status: proved
checked: CHECKED by Codex on the square, the sector curvature and the quadratic variation error.
source: https://github.com/diegoxfx/quantum-spin-preprints/blob/aa09278d736df9a3bc8766fed7d20906d8c2c20f/papers/qubit-exclusion/qubit-exclusion.pdf §§2–3, Theorem 2.1 and Lemma 3.1, pp. 3–6
found: 2026-12-28
---

## Statement

PROVED. Let $u,p,o$ be the three coordinate vectors, $h=p+o,z=u+o$ and $ab$ denote the pair of simplex points obtained by normalizing the two nonnegative vectors separately. For $q\ge0$ take both root vectors proportional to $u+qh$. Finite martingale trees, each move preserving the conditional mean of one block and fixing the other, can approach this root and have expected terminal distance to
\[
 \{ph,pu,hp,zp,oh,oz,ho,uo,uu\}
\]
tend to zero iff $q$ is an integer. For an integer the optimal common depth is $4q$. Split off $p$ on the first then second side, then $o$ on both in the same order. Read the passive side as a sum of $u,h$ or $z,h$ on emitted branches. Each residual cycle decreases $q$ by one.

## Why it works

For $x=(a,b,c),y=(d,e,f)$ set $r=b-c,s=e-f,D=cd-ae-rs$, $U=r/a,V=s/d,w=c/a$. At frozen $D/(ad)$ the directions are $(1,0,V),(0,1,0)$. Write $g(w)=1-\cos(2\pi w)$. On $[-1,0]^2$ use
\[
 F=(1+V)g(w)-Vg(w+U)-32U(1+U)V(1+V).
\]
Outside use $F=e^{-t}(64+g(\xi))-64+128t$ with the following pairs.
 
| Region | $t$ | $\xi$ |
|---|---|---|
| $U\ge0,V\le0$ | $-UV$ | $w$ |
| $U\le-1,V\ge-1$ | $(-1-U)(1+V)$ | $w+U$ |
| $U\ge-1,V\ge0$ | $(1+U)V$ | $w-(1+U)V$ |
| $U\le0,V\le-1$ | $U(1+V)$ | $w-UV$ |

Take $t=0$ inside. $B=ad\,t$ extends as the sum of the four products of positive parts of the displayed affine factors after clearing denominators. It is separately convex. Extend $\Psi=adF$ by $128B$ at $ad=0$. CHECKED the square curvatures are at least $(-V)(1+V)(64-4\pi^2)$ and $-64U(1+U)$. On each outside segment $|\xi'|\le|t'|$ gives curvature at least $e^{-t}(t')^2(64-4\pi-4\pi^2)$. The paper checks the one-sided slopes.
 
Stop on $a$ or $d\le\epsilon$ (either coordinate small), $|D|>\theta$, or at the horizon. At an $x$ move freeze $D/(ad)$ for Jensen. The correction has linear part $F_w(\Delta D-D\Delta a/a)$ of conditional mean zero, with error at most $C_\epsilon\|\Delta x\||\Delta D-D\Delta a/a|$ by local Lipschitz continuity of $F_w$ and its global bound for large jumps. CHECKED the total error is at most $C_\epsilon((ED_N^2)^{1/2}+\theta/\epsilon)$ by orthogonality and Cauchy–Schwarz. Both $D,B$ vanish at target leaves. Since $|\Psi-128B|\le66ad$, the upper bound at stopping is $66\epsilon+o(1)$ for fixed thresholds. Send terminal error, $\theta$, then $\epsilon$ to zero to force $g(q)=0$.

## Limits

The periodic test alone gives no depth bound. That needs the path argument in §4. I did not check all interface slopes or the channel realization.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no direct use. Integer winding of an auxiliary variable would need a specified conserved balance and a pressure comparison. The periodic obstruction alone also fits abelian models.
- Morrey’s rank-one convexity problem (2026-12-28) — ARGUED test for discrete hull sections after embedding, with the additional rank-one directions still to control.
