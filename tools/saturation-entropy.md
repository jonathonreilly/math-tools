---
name: Entropy adapted to a saturating interaction
does: Bounds a heterogeneous mean by a scalar Riccati solution with no Perron-vector prefactor.
use_when: A symmetric quadratic interaction is hidden behind componentwise saturation.
kind: decay-and-gaps
field: Nonlinear network dynamics
status: proved
checked: Codex derived convexity in entropy coordinates, repaired the singular initial endpoint and checked equality data.
source: https://arxiv.org/pdf/2612.34343 §§3–4 equations (3)–(9) pp. 3–6 and Appendix A p. 7
found: 2026-12-22
---

## Statement

PROVED for \(B=\beta A\) with \(A\) an undirected adjacency matrix, unit curing rate and \(\beta\ge0\). CHECKED same proof for any finite real symmetric entrywise nonnegative \(B\) with largest eigenvalue \(r\le1\). For \(v(0)\in[0,1]^N,\ N\ge1\), let
\[
v_i'=-v_i+(1-v_i)(Bv)_i,\qquad y=N^{-1}\sum_i v_i.
\]
For \(t\ge0\),
\[
 y(t)\le\begin{cases}(1-r)/(e^{(1-r)t}-r)&r<1,\\1/(1+t)&r=1.\end{cases}
\]

## Why it works

Choose \(h(s)=-s-\log(1-s)\) so that \(h'(s)(1-s)=s\). For \(H=\operatorname{mean} h(v_i)\), the Rayleigh bound gives \(H'\le-\operatorname{mean} q(v_i)\), with \(q(s)=s^2/(1-s)-rs^2\). With \(\eta=h(s)\), the derivative of \(q\circ h^{-1}\) is \(1+1/(1-s)-2r(1-s)\), increasing on the interior and with finite right limit at zero. Jensen twice gives \(y\le h^{-1}(H)\) and \(H'\le-q(h^{-1}(H))\). Compare with \(h(z)\) for \(z'=(r-1)z-rz^2\).

CHECKED endpoint — The cube is invariant and at \(v_i=1\) the derivative is \(-1\), so all coordinates are strictly below one at positive times. Start at \(\delta>0\) with \(z(\delta)=h^{-1}(H(\delta))<1\), enlarge the initial scalar to one **after** comparison, then let \(\delta\downarrow0\). This avoids evaluating \(h(1)\).

## Limits

The strict subcritical rate vanishes as \(r\uparrow1\). For equal row sums \(r\) and all-ones start equality holds. Regularity and criticality alone do not ensure equality for arbitrary starts (zero stays zero). The paper's initial equality wording needs this qualification.

## Tried on

- Yang–Mills (2026-12-22) — CHECKED substitution. Let \(R_i(s)\) be rectangular partition functions of time length \(s\), with \(i=0,1,2,3\) spatial sides doubled from \(D\) and the others fixed at \(D\). Take \(v_i=1-R_i(2D)/R_i(D)^2\) and weights \((8,4,2,1)/15\). In decreasing coupling the negative entropy derivative is the weighted mean of \(v_i(E_i(2D)-2E_i(D))\), where \(E\) is the expected action without its coupling. Test for positive drift on a fixed interval away from zero defect. A family trapped in that band for arbitrarily long coupling intervals kills the proposal. ARGUED a uniform drift would suffice for crossover. Open for Wilson.
