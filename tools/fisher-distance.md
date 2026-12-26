---
name: Partition defects from distance around Fisher zeros
does: Turn matching local cumulants and a short path avoiding both zero sets into a finite-size pressure bound.
use_when: Bulk terms cancel through high order but continuation along the real segment is costly.
kind: decay-and-gaps
field: Statistical mechanics
status: proved
checked: CHECKED the cumulant and covering arguments by hand. Added a relative Poisson comparison below.
source: https://hexagonmath.org/2612.08259v1 §§1–2 Theorem 1 and proof, §3 path construction
found: 2026-12-26
---

## Statement

PROVED. On the side-$n$ discrete $d$-torus take independent site variables with common probability law, and $H_n$ the sum over translates of the same finite list of bounded real local functions, each support of coordinate diameter at most integer $r\ge1$. Put $A=\sum\|\varphi_i\|_\infty$, $Z_n(z)=E e^{zH_n}$, $m=\lceil n/r\rceil$, $n>r$. Delete the zeros of $Z_n Z_{2n}$ from $|z|<R$. For $0<\beta<R$, let $s$ be the distance from 0 to $\beta$ in its complete curvature $-1$ metric, $\rho=\tanh(s/2)$. Then
$$|2^d\log Z_n(\beta)-\log Z_{2n}(\beta)|\le 2^{d+2}AR n^d\,\rho^m/(1-\rho).$$
CITED by the authors in a Wilson setting. The path may wind around zeros.

## Why it works

CHECKED. A joint cumulant of $j$ translates can survive only if the support intersection graph is connected. For $jr<n$ a rooted cluster lifts consistently since a cycle cannot wind. Its translates per rooted shape scale by volume. Thus the normalized logs agree through degree $m-1$. Lift to the unit disc with 0 over 0 and a lift of $\beta$ of modulus $\rho$. Each analytic log divided by its volume has real part at most $AR$. Carathéodory gives coefficient bound $2AR$ after the constant. Sum the difference tail and take real parts to erase monodromy.

**CHECKED refinement (my derivation).** In any common hyperbolic zero-free domain containing both endpoints let $f_j=\log|Z_j|/j^d$ for $j=n,2n$. Let $B$ be a common harmonic majorant and $U_j=B-f_j$. Then at the target
$$|f_n-f_{2n}|\le\frac{2\rho^m}{1+\rho^{2m}}(U_n+U_{2n}).$$
Indeed on a concentric circle of radius $b\in(\rho,1)$ in the cover, the difference of lifted $U$'s has Fourier modes $|k|<m$ zero. Rotate the target to the positive axis and put $t=\rho/b$. For Poisson kernel $P_t=(1-t^2)/|1-te^{i\theta}|^2$,
$$P_t(1-2t^m\cos(m\theta)/(1+t^{2m}))=
\frac{1-t^2}{1+t^{2m}}\left|\sum_{k=0}^{m-1}t^ke^{ik\theta}\right|^2.$$
This has degree $m-1$ and integrates to zero against the difference. Bound the surviving cosine by one using positivity and let $b\uparrow1$. For centred $H$ Jensen gives $U_j(\beta)\le AR$ with $B=AR$. This removes the geometric-tail denominator. For general $H$ subtract its extensive mean or use $U_j\le A(R+\beta)$.

## Limits

Distance must be bounded **above** to prove smallness. A curve costs at most $\int 2|dz|/\mathrm{dist}(z,\partial G)$ for open domain $G$. Near a wall this estimate can lose the leading constant. A lower bound from zeros can exclude a certificate, never supply it. The improvement still pays volume.

## Tried on

- Yang–Mills (2026-12-26) — CHECKED reduction, open hypothesis. Attach four outgoing links to each site under independent Haar measure. Use the six plaquette half-traces per site, mean zero, $A=6,r=1$. The omitted action constant cancels. At $D\ge3$ the refinement gives $|\Phi_2|\le384R D^4\tanh(s/2)^D$. For $R=2\beta$, it suffices that $2D e^{-s}\ge\log(76800\beta D^4)$ since $\log\tanh(s/2)\le-2e^{-s}$. Test the shortest path on the actual joint zero set. A separating wall with $s\ge\log D-O(1)$ defeats this criterion. An upper bound relying only on locality and boundedness would transfer to compact U(1). No such Wilson bound is established.
- Three-dimensional Ising criticality (2026-12-26) — ARGUED. Test proposed finite-size zero-free sectors against a lower bound for the critical torus defect. This constrains sector geometry, without determining exponents.
