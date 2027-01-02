---
name: Odd angular frequencies on nested annuli
does: Keep strict diameter losses at infinitely many scales in a metric with log-Lipschitz first derivatives.
use_when: A small perturbation must defeat every direction while later perturbations preserve earlier strict inequalities.
kind: counterexample
field: Riemannian geometry
status: proved
checked: Codex checked the odd-frequency selection, detour constants and multiplicative tail estimate. No independent geodesic regularity proof.
source: https://arxiv.org/pdf/2612.37428v1 Lemma 4.1, §§4.1–4.2 and Theorem 1.3, PDF pp. 7–11
found: 2026-12-29
---

## Statement

PROVED · There exists a complete plane metric with \(g_E\le g\le(17/16)g_E\), first derivative modulus \(O(t\log(e/t))\) for \(0<t\le1\), and \(\operatorname{diam}_g B_g(0,R)<2R\) for every \(R>0\).

Choose smooth cutoffs \(0\le\chi,b\le1\). Support \(\chi\) in \([1,4]\) with plateau 1 on \([2,3]\). Take \(b\) even and \(2\pi\)-periodic, 1 where \(\cos\ge0\), 0 where \(\cos\le-1/2\). At \(\rho_k=32^{-k}\), \(k\ge1\), add \(\varepsilon_k\chi(r/\rho_k)b(N_k\theta)dr^2\) to the Euclidean metric. Take \(N_k\) odd, \(\delta_k=\rho_k/N_k\), \(\varepsilon_k=\delta_k^2\log(e/\delta_k)\), \(N_k^2\varepsilon_k\ge10^4\), and cap amplitudes as below.

## Why it works

PROVED · At each smooth finite stage, equality at \(R_k=8\rho_k\) would give a minimizing geodesic through zero. Odd frequency puts one orientation on the high plateau. Uniqueness forces a radial segment there. Across \([2\rho,3\rho]\) shift through angle at most \(\pi/N\) to a zero of \(b\), using the outside quarters for linear ramps. CHECKED · The length divided by \(\rho\) is at most \(1+\varepsilon/4+36\pi^2/N^2<1+\varepsilon/3\le\sqrt{1+\varepsilon}\).

Start the cap at \(1/16\). After measuring stage diameter \(D_k<2R_k\), reduce the cap to the lesser of its current value and \(((2R_k/D_k)^2-1)/2\). At fixed radius increasing \(N\) drives the amplitude to zero and \(N^2\varepsilon\) to infinity. Disjoint supports bound the entire future increment by the cap times \(g_E\). Thus the final ball shrinks and distances increase by at most the square root of one plus the cap. Strict loss persists. Cutting minimizing paths to a smaller radius propagates the additive loss to larger radii.

## Limits

The derivative and second derivative of each perturbation cost \(O(\delta\log(e/\delta))\) and \(O(\log(e/\delta))\). Use the latter for \(t\le\delta\) and twice the former otherwise. Only the supports at the two endpoints contribute. This does not give Lipschitz first derivatives or a uniform fractional diameter loss.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) — No direct use seen. The construction lets the next frequency depend arbitrarily on earlier strict margins. A fixed Wilson trajectory provides no such choice.
