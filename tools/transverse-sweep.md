---
name: Transverse sweeps for weighted rare events
does: Factor a weighted intersection into a mean and a relaxed tail by two changes of variables.
use_when: A good connecting segment gives transverse families with small variation at opposite ends but no global mixing estimate.
kind: comparison
field: Area-preserving dynamics
status: proved
checked: Author of this entry checked both changes of variables including multiplicity and the slope margin by hand.
source: §5 fast bridge theorem https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Positive-Metric-Entropy-for-the-Standard-Map-at-Large-Parameters-September-23-2026/build/sections/bridge.tex#L13-L54 | §5 graph sweeps https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Positive-Metric-Entropy-for-the-Standard-Map-at-Large-Parameters-September-23-2026/build/sections/bridge.tex#L303-L531
found: 2026-12-22
---

## Statement

**PROVED in graph coordinates. CHECKED abstraction.** On the unit area torus take measurable \(W\ge0,H\), threshold \(h>0\), and an eligible part \(A\) of \(\{H>h\}\). Suppose \(A\) lifts into the image of \(D=\{(s,y):s\in E,\ y\in D_s\subset I_y\}\) under \(P(s,y)=(X(s,y),y)\). The map is defined on \(E\times I_y\), with \(H\circ P>h/2\) there. For each \(s\), let \(Q_s(u,y)=(u,\Theta_s(u,y))\) on \(I_x\times D_s\) satisfy \(W(P(s,y))\le W(Q_s(u,y))+\epsilon\), \(\epsilon\ge0\). Both intervals have finite positive length. Assume jointly measurable data and maps, each map injective in a plane lift, countably piecewise restrictions of \(C^1\) diffeomorphisms with absolute Jacobians in \([m,M]\), \(0<m\le M\), and multiplicity at most \(K\) after projection. Then
\[
 \int_A W\le \frac{MK}{m|I_y|}\Pr(H>h/2)
 \left(\frac{K}{m|I_x|}\mathbb EW+\epsilon|I_y|\right).
\]

## Why it works

**CHECKED.** Sweeping the full \(y\)-interval gives \(m|E||I_y|\le K\Pr(H>h/2)\). Integrating the second inequality first in \(u\) and using change of variables bounds the slice integral over \(D_s\) by the parentheses. Return through the first map at cost \(M\) and integrate over labels.

**PROVED.** For \(q_{i+1}=2q_i+k\sin(2\pi q_i)-q_{i-1}\pmod1\), uniform \((q_0,q_{-1})\), set \(M_0=2\pi k+4\). Write \(T_{d,e}\) for the derivative from pair \(d\) to pair \(e\). The paper takes a bridge of length \(n\) with \(\log_{M_0}\|T_{a,a+n}\|\ge c_b n\) for a fixed \(0<c_b<1\). Each observation is a uniformly bounded Lipschitz function of a bounded number of \(1-\log_{M_0}\|T_{d,e}\|/|e-d|\), \(e\ne d\), with indices within \(\kappa n\) of its own end. For fixed bounds and \(h>0\), sufficiently large \(k,n\), the integral on this bridge event intersected with \(\{H>h\}\) is at most \(C(\mathbb EW+M_0^{-\sigma n})\Pr(H>h/2)\) for absolute \(\kappa,\sigma>0\). Many eligible middle times permit averaging. The graphs fix distant coordinates by finite boundary problems. Opposite slopes bounded by \(a_0<1\) give uniqueness of intersection and a Jacobian factor at least \(1-a_0^2\).

## Limits

**ARGUED.** Neither conditioning on the bridge nor normalizing its mass is allowed in this bound. I did not check every Dirichlet graph estimate. In higher dimensions separate bounds on individual directions need not control the determinant.

## Tried on

- ARGUED · Yang–Mills (2026-12-22) — Untested. A coarse good slab could permit a weighted comparison of two rare boundary events. First check for graph widths and full Jacobian bounds uniform in the number of boundary variables. An area-dependent multiplicity would defeat this use.
