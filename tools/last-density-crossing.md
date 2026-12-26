---
name: Last density crossing for a boundary trial function
does: Find a ball with controlled doubling whose trace Rayleigh quotient is at most a constant over the prescribed exterior scale.
use_when: A cutoff pays the inverse square of its radius but local boundary measure is uncontrolled.
kind: multiscale
field: Subelliptic spectral geometry
status: proved
checked: CHECKED by Codex for both crossing cases, the doubling constant and the scale cancellation.
source: https://arxiv.org/pdf/2612.40913v1 §5 Lemma 5.1 and (5.1)–(5.3), pp. 18–20
found: 2026-12-26
---

## Statement

PROVED. Let $\Omega$ be a nonempty bounded connected domain with Euclidean $C^2$ boundary in the Heisenberg group $\mathbb H^n$, $n\ge1$, horizontal dimension $2n$, homogeneous dimension $Q=2n+2$. Use Carnot–Carathéodory balls of Haar volume $b r^Q$, horizontal gradient $\nabla_H$, and perimeter $dP_H$ (the length of the horizontal normal components times Euclidean surface area). For $R\le d(p,\Omega)\le2R$, $R>0$, there exist $x\in B(p,3R)$ and $0<r\le R$ with
\[
 v_x(r)=\tfrac b2(r^2/R)^Q,\qquad v_x(2r)\le2^{2Q+1}v_x(r),\quad v_x(s)=|\Omega\cap B(x,s)|.
\]
Some smooth $0\le\phi\le1$ supported in $B(p,5R)$ has positive boundary square integral and
$\int_\Omega|\nabla_H\phi|^2/\int_{\partial\Omega}\phi^2\,dP_H\le C_n/R$.

## Why it works

CHECKED. Walk from $p$ to an interior $q$ along a horizontal curve shorter than $3R$. If $v_q(R)$ reaches half a ball, move the center back to equality. Otherwise fix $x=q$ and take the last crossing of the specified power law, using full density at small radii and continuity. When $2r\le R$ the upper envelope still holds at $2r$. Otherwise use $b(2r)^Q$ and $R/r<2$. A scaled bump equal to one on the small ball costs at most $C_n v_x(2r)/r^2$. CITED relative isoperimetry gives boundary mass at least $c_n v_x(r)^{1-1/Q}$ since the occupied fraction is at most half. The remaining factor $v_x(r)^{1/Q}/r^2$ is exactly proportional to $1/R$.

## Limits

The constants depend on homogeneous dimension, cutoff and isoperimetry. The paper then packs the exterior layer using an ambient Sobolev inequality. I did not check its trace compactness or matching lower bound.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, failed as a direct gap tool. This constructs low-energy trials and gives an upper eigenvalue bound. On configuration space the dimension also grows with the cutoff. Only try the crossing argument after deriving a reverse energy estimate in fixed physical dimension.
