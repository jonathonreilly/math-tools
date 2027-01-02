---
name: Separation of two large random clusters by a vertex test
does: Controls a rare separator event even after requiring two distinct large clusters.
use_when: Opening one edge can create a witness or merge and destroy the two witnesses.
kind: comparison
field: Percolation
status: proved
checked: Codex checked the rooted share interpolation, curvature inequality, singleton concavity and zero-field cancellation
source: https://arxiv.org/pdf/2612.37386 Theorem 1.2 p. 2 and Proposition 5.1, §§5.1–5.5 pp. 7–12
found: 2026-12-29
---

## Statement

PROVED. On a finite graph assign edges probabilities \(p_e\in[0,1]\), take \(1<q<2\), and weight configurations by independent bond probabilities times \(q^{\#\text{open components}}\), counting isolated vertices. Give vertices nonnegative weights. A cluster is large if its weight is at least \(n>0\). For any possibly overlapping \(A_-,A_+,S\), let \(D\) require distinct large clusters hitting \(A_-,A_+\) respectively. Let \(V_S\) require every cluster meeting \(S\) to be small. For \(t=(2-q)/500\),
\[
P(D\cap V_S)\le P(D)P(V_S)^{t^2}.
\]
If \(P(V_S)^{t^2}\le1/5\), then \(4P(D)/5\le P(D(A_-,S))+P(D(S,A_+))\) since a large cluster meeting \(S\) differs from at least one witness.

## Why it works

PROVED. Activate clusters independently with probability \(1/q\), making their active weight one. Use a ghost with edge odds \(e^{H_i}-1\), divide out its extra \(q\), and a field \(B\) on active vertices. Put \(a=(t+5t^2)/10,\ b=(t-5t^2)/10\). Induct with the stronger inequality
\[
Z_{\rm pen}Z_{+1}^a\le Z_{+t}^{3/5} Z_{-t}^{2/5} Z_{-1}^{b} Z_{\rm miss}^{t^2}.
\]
Here pen is the original sum on \(D\cap V_S\) penalized by \(e^{-aH(U)}\) on the union \(U\) of clusters meeting \(S\). Miss is the ghost sum on \(V_S\) with no connection from \(S\) to the ghost. For \(Z_\sigma\) average \(e^{\sigma B(\mathrm{active})}\) over colors. In the ghost sums at \(+1,-1\) force the ghost active, inactive respectively. In the original sums on \(D\) at \(+t,-t\), respectively maximize over one eligible witness forced inactive, or force all large clusters inactive. The rooted variant multiplies the four integrands by \(q1_{\{s\ \mathrm{active}\}}\) at \(s\in S\).

CHECKED. At an incident edge of odds \(w\), write \(u,v\) for the original open shares of pen and \(+1\). The paper bounds \(u\le v\) by FKG. Increase the deletion field at the far endpoint by \(x\) with \(e^x=1+w(1-u/v)\) for \(v>0\). Compensate the four contraction coefficients by \(w_\sigma=1+w-e^{\sigma x}\). The rooted active merge has weight one. This split is exact at \(\pm1\), and the paper uses witness comparison at \(+t\) and reverse injection at \(-t\). The left shares now match, giving equality in Hölder after taking power \(1/(1+a)\). The scalar comparison is
\(3f(tx)/5+2f(-tx)/5+b f(-x)\le a f(x)\), with \(f(z)=\log(w/(1+w-e^z))\). Values and slopes agree at zero. Since \(t^2+b=a\) and \(f''\) increases, the second derivative suffices. Endpoints follow by continuity or zero product.

PROVED. Removing the root uses singleton estimates and the centered color generating function. CHECKED. The second derivative of \(((1-m)/(1+(q-1)m))^a\) has sign \(qa-(2-q)-2(q-1)m<0\) for \(0\le m<1\), giving the tangent estimate (5.13). At zero fields the powers cancel since \(a=b+t^2\).

## Limits

ARGUED. I did not independently establish all color injections or the full comparison of fields in (5.14)–(5.17). The exponent vanishes at two. To get the factor \(1/5\) requires \(P(V_S)\le 5^{-1/t^2}\). A generic binary label gives neither this color rule nor FKG.

## Tried on

- ARGUED · Yang–Mills (2026-12-29), failed for a direct center-color substitution. Even an FK representation at \(q=2\) would yield zero exponent here. Check positive cluster weights and a weight-one active merger before attempting the induction.
- ARGUED · Continuity for random-cluster models (2026-12-29). The source applies the estimate in dimension at least three on the nearest-neighbor lattice. An extension to other graphs would still need the geometric midpoint and growth estimates of §4.
