---
name: A queue bound for crossings of moving projections
does: Charge weighted pairs that exchange order to integrated multiplicity excess and one quadratic terminal correction.
use_when: A moving family of intervals crosses many probes and a naive pair count repeatedly charges the same overlap.
kind: bound
field: Geometric measure theory
status: proved
checked: Codex by hand, the two queue estimates, moving endpoint inequality and integration by parts
source: https://hexagonmath.org/2612.08150v1 §§3–4 star inequality, §§5–6 averaging and certificate
found: 2026-12-26
---

## Statement

PROVED. In orthonormal coordinates $(u,v)$ take a finite family of segments. For $p_k=u+kv$ let $n_k(p)$ count projected segments over $p$, $E(k)=\int(n_k-1)_+\,dp$. Take disjoint subfamilies $C,R$, after finite cuts if desired. On $C$ require $h\le v\le0$, no segment identically at 0, and on $R$ require $v\ge0$. Fix $h<0\le t_0,\ k_0<k_1$, smooth positive $\lambda$. With unit tangent $\tau$ let $a_k=|\tau_u+k\tau_v|$. Denote by $A_k$ and $B_k$ the minima on $[k,k_1]$ of $\lambda a$ and $a$, respectively. For points $b\in R,c\in C$, let $k^*=(u_c-u_b)/(v_b-v_c)$, ignoring null ties. Then
$$
 \int_R\!\int_C \frac{\mathbf1_{[k_0,k_1]}(k^*) A_{k^*}(b) B_{k^*}(c)}
 {\max(v_b,t_0)-h}\,ds_c ds_b
 \le\int_{k_0}^{k_1}\lambda E\,dk+\frac{\lambda(k_1) E(k_1)^2}{2(t_0-h)} .
$$
Only evaluate the amplitudes on the indicated event.

## Why it works

CHECKED. At fixed $k$, give each centre segment weight $B_k/a_k$ (zero at zero). Write $N,r$ for centre and leaf multiplicities and $g\le N$ for weighted centre density. Set $Y(p)=\max_{z\le p}\int_z^p(g-1)$ and $f=g-Y'$, equal to 1 on busy intervals and at most 1 elsewhere. Output on $\{N=0\}$ costs at most $\int(N-1)_+$ by mass balance. Thus $\int rf\le E$. With $Z(p)=\int_{-\infty}^p(n-1)_+$, $Y\le Z$. Where $N\ge1$, $ZZ'-YY'\ge Zr$. Where $N=0,Y>0$, it is at least $Z(r-1)_++Y$. Hence $\int rY\le E^2/2$.

PROVED. Along $p_k(b)$, let $X$ be cumulative crossing mass weighted by $B$ at crossing. At a positive queue, the leftmost maximizing endpoint has incoming density at most 1, so motion of that endpoint and interval length together cost at most $v_b-h$. Frozen weights only increase. At an empty queue use the actual density. Thus $X'\le (d/dk)Y_k(p_k(b))+(v_b-h)f_k(p_k(b))$. Integrate against the nondecreasing $A$ divided by the displayed denominator. The starting and interior integration-by-parts terms have favorable sign. Projection of the remaining terms gives the two estimates above.

## Limits

Height separation gives one crossing per pair. The terminal charge can dominate. I did not check the numerical dual certificate or the reduction from arbitrary rectifiable barriers. The paper distinguishes partial formalization from program verification.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Untested. If transfer levels are followed in coupling, try charging repeated crossings of a threshold against excess density. Reject without a uniform ordering of velocities and a terminal excess bound. Free abelian modes can also have ordered velocities, so no gap follows from this alone.
- Opaque set problem for the unit square (2026-12-26) · ARGUED. Replace the disk projection lengths by square widths and retain the star inequality before averaging.
