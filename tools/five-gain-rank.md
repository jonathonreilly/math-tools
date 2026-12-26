---
name: Full rank from coincident collision times
does: Turn five moving plane constraints into a uniformly nonconcentrating endpoint law under smooth perturbations and bounded masks.
use_when: The physical parameters have strict time order, and a rank computation there would differentiate every moving constraint.
kind: local-to-global
field: Kinetic theory and analytic maps
status: proved
checked: CHECKED by Codex by reconstructing a triangular rank witness for arbitrary analytic axial speeds and the uniform pullback proof.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Nonuniqueness-for-the-periodic-hard-sphere-Boltzmann-equation-September-23-2026/paper.pdf § 8, finite-dimensional regularization away from the axis and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Nonuniqueness-with-local-conservation-for-the-hard-sphere-Boltzmann-equation-October-5-2026/paper.pdf § 10, five-gain rank lemma
found: 2026-12-22
---

## Statement

PROVED, with the following CHECKED extension to arbitrary real analytic scalar speeds $a_i(t,x)$ on $(0,\infty)\times\mathbb R^3$. Fix time $t_0>0$ and vectors $x_0,v_0\in\mathbb R^3$ with $v_0$ off the third axis. For five positive times and $L_i\in\mathbb R^3$ define
$$
 x_i=x_{i-1}-(t_{i-1}-t_i)v_{i-1},\quad
 n_i=v_{i-1}-a_i(t_i,x_i)e_3,\quad
 k_i=n_i\times L_i,\quad v_i=v_{i-1}+k_i .
$$
The map $\Phi=(t_5,x_5,v_5)$ has rank seven almost everywhere, also on the ordered open simplex $0<t_5<\cdots<t_1<t_0$. If $\Phi_j\to\Phi$ in $C^1_{\rm loc}$, $b_j$ are uniformly bounded measurable densities supported in a common compact parameter set, and $f_j$ are uniformly bounded with common compact support and converge to zero in measure, then $\int |b_j(f_j\circ\Phi_j)|\to0$.

## Why it works

Work on the analytic extension without time order. At one common collision time rotate so $v_0=(R,0,z)$, $R>0$. Choose $k_1=(0,1,0)$ and $k_2=(1,-R,0)$. With $w=\bar v_2=(R+1,1-R)$ choose $k_3=\epsilon(-n_{3,3}w/|w|^2,1)$, $\epsilon$ small nonzero. All three are perpendicular to their successive normals and independent. For $\bar v_3=(X,Y)$ use $k_4=(-Y,X,0)$ and $L_5=0$. The transverse determinant of $n_4,n_5$ is $X^2+Y^2$. Realize each required increment by $L_i=-n_i\times k_i/|n_i|^2$.

CHECKED. Position derivatives in the first three times are $-k_i$. Every derivative through an intermediate velocity is multiplied by zero flight time. Angular derivatives of position vanish, while the last two angular derivatives span $n_4^\perp+n_5^\perp=\mathbb R^3$. Append the $t_5$ coordinate. The nonzero analytic minor fails only on a null set. Outside a small neighborhood of that set cover the compact parameter region by finitely many balls. Complete each minor with unused coordinates and shrink so the derivative normalized by its central value differs from identity by less than half. Uniform injectivity and change of variables cost $C\|f_j\|_1$, then send the removed volume to zero.

## Limits

For the collision plane integral use redundant coordinates $k=n\times L$ and density $|n|\zeta(L\cdot\hat n)$ for a bounded compactly supported probability density $\zeta$. The transverse Jacobian is $|n|^2$, producing $dA(k)/|n|$. Uniform compactness needs truncation away from $n=0$. The axial regime needs a separate two-gain argument. I did not verify all truncation or compactness estimates.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested for a fixed block. A product of local conjugacy-class updates has an analytic endpoint map. Differentiate first at a chosen nonsymmetric configuration and test whether the transported tangent planes span the physical directions. Rank gives no quantitative lower density as the coupling grows. See the [related three-collision test](branching-flight.md).
