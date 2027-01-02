---
name: Recovering a primitive at fixed time by thinning a light cone
does: Read off a short integral of initial velocity with a relative-to-mass error proportional to the active width.
use_when: The observation time cannot shrink but most of the domain of dependence carries exactly zero data.
kind: bound
field: Nonlinear waves and computable analysis
status: proved
checked: CHECKED here, the support, bootstrap and rescaled error
source: https://arxiv.org/pdf/2612.36466 Lemma 4.2 and Thm 4.3, pp. 27–31
found: 2026-12-27
---

## Statement

PROVED. Fix $t>0$, $0<y\le2t$. On $0\le s\le t,\ y-2t+s\le x\le y-s$ let $u$ be $C^2$ up to the boundary, solving $u_{ss}-u_{xx}+Q(u)=0$, $u(0,x)=0$, $u_s(0,x)=g(x)$. Let $Q$ be locally Lipschitz with $Q(0)=0$ and $|Q(v)|\le L|v|$ on $|v|\le1$, $L\ge1$. Assume $g=0$ on $[y-2t,0]$, $G=\frac12\int_{y-2t}^y|g|<1/2$, $Lty\le1$. Then
$$\left|u(t,y-t)-\tfrac12\int_{y-2t}^y g\right|\le LtyG.$$

## Why it works

CHECKED. The free solution is bounded by $G$. Uniqueness on subcones based on zero data (Gronwall in the characteristic integral formula) makes $u$ vanish wherever $x+s\le0$. Thus the nonlinear integral has spatial width at most $y$ at every time. Up to any first unit crossing its sup cost is at most $Lty\|u\|_\infty/2$, forcing $\|u\|_\infty\le2G<1$.

PROVED use. Put a smooth bump $h$ on $[0,1]$, flat at the endpoints, $|h|\le1$, into copies with left ends $2^{-j}$, widths $2^{-j-3}$ and heights $2^{-j^2}$, $j\ge1$. Sum them as initial velocity on a $2\pi$ period. For $Q(v)=v+v^3$, $t=1/4$, $j\ge2$, $y=2^{-j}+a2^{-j-3}$, $0\le a\le1$, divide the observation by $A_j=2^{-j^2-j-4}$. It recovers $\int_0^a h$ within $2^{1-j}$ since $G\le2A_j$ and $\sum_{k>j} A_k/A_j\le2^{-2j-1}$.

## Limits

The error is relative to absolute mass, not the signed integral. The recovery needs about $j^2+j$ extra precision bits. The original hard integration input is CITED. I did not verify the entire complexity equivalence.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, fails for direct Euclidean time propagation. There is no sharp vanishing cone in a positive heat kernel.
