---
name: Separating smooth evolutions with accumulating packets
does: Constructs identical full observable jets with unequal values arbitrarily soon at one fixed observer.
use_when: A local sign symmetry hides Cauchy data and propagation can bring two packets to the same point.
kind: counterexample
field: Hyperbolic equations and general relativity
status: proved
checked: CHECKED by Codex by hand for the flatness, normalized tail, constraint linearization and arrival amplitude. Local PDE theory imported.
source: https://doi.org/10.5281/zenodo.25644278 §§2.1–2.4 pp. 2–4, Theorem 1
found: 2026-12-28
---

## Statement

**PROVED** using **CITED** smooth Cauchy theory. For $\mathrm{Ric}=8\pi\,d\phi\otimes d\phi$, $\Box_g\phi=0$ on a collar of a marked three-torus, there are two smooth constrained data sets having common metric, second fundamental form and zero scalar displacement. The velocities differ by more than a global sign. In Gaussian coordinates all metric and stress derivatives coincide on the entire initial slice, yet along the same marked normal the Ricci contractions are positive and zero respectively at times tending to zero.

## Why it works

**CHECKED.** In a small coordinate interval let $r_j=r_1\,4^{1-j}$, $b_j=e^{-1/r_j^2}$ and $P(x)=\sum b_j B(x/r_j-1)$ for an even smooth bump supported in $(-1/10,1/10)$ with $B(0)=1$. Use $\pi_\pm=\epsilon(P(x)\pm P(-x))$. All derivatives decay at zero. For $h=\psi^4\delta,K=Hh$ solve $-8\Delta\psi+6H^2\psi^5=8\pi\pi_\pm^2\psi^5$ at mean $\psi=1$. The linearization in the mean-zero correction and $6H^2$ is $-8\Delta w+s$, invertible by taking the mean first. Integration gives $s=6H^2>0$ for nonzero sufficiently small data. The two squares agree. Local sign symmetry off zero and continuity give the jet claim.

Odd reflection kills the minus velocity at the center. Put $c=\psi(0)^2$ and rescale $(t,x)=(cr_j\tau,r_j\xi)$, also scaling transverse space by $r_j$. Divide the even solution by $cr_j\epsilon b_j$. The metric after constant normalization converges smoothly to Minkowski. The past at $(1,0)$ excludes older packets. Younger packets contribute at most $C_k\sum_{\ell\ge1}4^{k\ell}e^{-(16^\ell-1)/r_j^2}\to0$ in each fixed derivative norm. Local wave stability and the one-dimensional wave formula give limiting time derivative one. Undo scaling to obtain $8\pi\epsilon^2 b_j^2(1+o(1))$.

## Limits

**CHECKED.** Smooth jets give no analytic continuation here. The full matter data differ. A fixed absolute error would swamp the signal.

## Tried on

- Yang–Mills (2026-12-28). **ARGUED, untested.** A warning for determining a long-time gap from short-distance expansions. Kill this analogy if the proposed observable class has a uniqueness theorem from those data, for example a convergent analytic expansion on the required domain.
