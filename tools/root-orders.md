---
name: Two valuation minima for a relative root form
does: Compute the boundary correction between allowable source poles and canonical extension of a root line.
use_when: A rank-one pluricanonical system degenerates and horizontal poles collide over the special fiber.
kind: algebraic
field: Complex geometry
status: proved
checked: Codex recomputed the base Jacobian, minimum bounds and a collision on a disk.
source: [Manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Orbifold-and-logarithmic-Iitaka-subadditivity-September-26-2026/paper.pdf) §3, rank-one comparison, divisorial order and boundary [TeX lines 446–633](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Orbifold-and-logarithmic-Iitaka-subadditivity-September-26-2026/build/sections/root-comparison.tex#L446-L633) | [Manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/B-semiampleness-for-compact-log-smooth-Kahler-fibrations-September-10-2026/paper.pdf) §4, order of a root volume [TeX lines 153–266](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/B-semiampleness-for-compact-log-smooth-Kahler-fibrations-September-10-2026/build/sections/orders.tex#L153-L266)
found: 2026-12-22
---

## Statement

PROVED (local calculation). Work over a complex disk with parameter $t$, on a smooth proper family over the punctured disk with smooth resolved total space over the disk. Resolve the joint support of the central fiber, boundary and divisor of a meromorphic relative $m$-plurivolume $s$, $m>0$, to simple normal crossings. Write $\tau=s^{1/m}$, $\Omega=\tau\wedge dt$. Require the horizontal log bounds for $s$ with rational boundary $0\le\Delta\le1$, using reduced exceptional boundary. For **all** vertical primes $E$ put $a_E=v_E(t)$, $l_E=v_E(\Omega^{\otimes m})/m$, $\delta_E=\Delta_E$. Set
$$
 \alpha=\min_E(l_E+\delta_E)/a_E,\qquad
 \beta=\min_E(l_E+1-a_E)/a_E.
$$
For divisible $q>0$ clearing $m$ and denominators, $\varphi(t)\Omega^q$ satisfies the source pole bounds iff $v_0(\varphi)+q\alpha\ge0$. The largest rational $b$ for which $t^{-1-b}\Omega$ is logarithmic is $\beta$. Thus the correction $T=\alpha-\beta$ satisfies
$$
 \min_E[1-(1-\delta_E)/a_E]\le T\le\max_E[1-(1-\delta_E)/a_E]\le1.
$$
For the Hodge interpretation assume the pulled-back root spans the specified highest eigenline, its canonical extension after unipotent base change is tested by regular relative top forms with the designated horizontal log poles on the resolved root cover, and further powers pull that extension back. Keep primes over every $E$. Then $\beta$ is its normalized frame order.

## Why it works

CHECKED by hand. The source order is $a_E v_0(\varphi)+q(l_E+\delta_E)$. In a log basis the twisted total form has exponents $l_E+1-(1+b)a_E$. Nonnegative exponents suffice on further resolutions since a wedge contains at most one copy of a given logarithmic normal differential. On $t=u^N$, the total form for $u^{-Nb}\tau$ is $u/N$ times the pullback of $t^{-1-b}\Omega$. The factor $u$ removes vertical log poles. A negative exponent $c_E$ gives shifted order $e(c_E+a_E/N)<0$ above $E$ for large divisible $N$, for any ramification $e>0$. Finally $\beta=\min(x_E-c'_E)$ with $x_E=(l_E+\delta_E)/a_E$ and $c'_E=1-(1-\delta_E)/a_E$. Bounding each $c'_E$ by its extrema proves the bounds even with different minimizers. A base rescaling shifts both minima equally.

## Limits

CHECKED on $\tau=dx/(x^2-t)$. Setting $x=uz,\ t=u^2$ gives relative factor $u^{-1}$, hence order $-1/2$. Looking only at the original central component gives zero. CITED in the papers and not verified here is the mixed Hodge extension theorem. Passing to global sections also requires control of source primes contracted into codimension at least two.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no use seen. The Wilson measure supplies neither this holomorphic eigenline nor a divisor test for its pressure.
- Generalized abundance — ARGUED, untested. Check actual section lattices of a proposed moduli part before attempting positivity.
