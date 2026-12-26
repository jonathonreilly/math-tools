---
name: Removing pairwise resonances before a joint frame estimate
does: Control the packet energy summed over distant modulations while paying once for discarded frequency mass.
use_when: Near-stationary pairs occupy tiny sets but cutting those sets out of the Gram kernel would destroy smoothness.
kind: bound
field: Oscillatory integrals
status: proved
checked: Codex checked the exceptional area, phase derivative margins, spatial grid, row sums and final powers.
source: [Manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Diagonal-Fourier-extension-for-positively-curved-surfaces-in-three-dimensions-September-24-2026/Diagonal-Fourier-extension-for-positively-curved-surfaces-in-three-dimensions-September-24-2026.pdf) §5, removing resonant frequencies and joint bound for the initial coefficients [TeX lines 14–218](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Diagonal-Fourier-extension-for-positively-curved-surfaces-in-three-dimensions-September-24-2026/build/sections/04-sparse.tex#L14-L218)
found: 2026-12-22
---

## Statement

PROVED (joint analysis step). Let $Q_0\subset\mathbb R^2$ be compact, $\|h\|_3\le1$ supported there. Use a fixed smooth real phase $\phi$ with bi-Lipschitz gradient and bounded derivatives of positive order on a fixed compact convex neighborhood containing the windows. For sufficiently small $\mu>0$, take at most $\mu^{-8}$ points $a_B\in\mathbb R^3$ at mutual distances at least $\mu^{-40}R$, $R\ge\mu^{-100}$. Choose dyadic $N$ with $4R\le N^2<16R$, $\delta=N^{-1}$. Use real smooth compactly supported windows $\chi_\nu(\xi)=\chi((\xi-\nu)/\delta)$, $\nu\in\delta\mathbb Z^2$, meeting $Q_0$, in squares of side $D\delta$. Fix $Z<\infty$.

One deletion $h_*=h1_{Q_0\setminus\Omega}$ with $|\Omega|\lesssim\mu^{24}$, $\|h-h_*\|_1\lesssim\mu^{16}$ gives, for every common shift $u\in\mathbb R^3$,
$$
 b_{\nu B}=\sum_{z\in(\delta/D)\mathbb Z^2,\ |z|\le Z}
 \left|\int h_*\chi_\nu e^{2\pi i[(a_B+u)\cdot(\xi,\phi(\xi))+N^2z\cdot\xi]}\,d\xi\right|^2,
 \quad \sum_B b_{\nu B}\lesssim\delta^2\int_{\operatorname{supp}\chi_\nu}|h_*|^2.
$$
Consequently $\delta^2\sum_{\nu,B} b_{\nu B}^{3/2}\lesssim\delta^6$. Constants depend only on the fixed geometry and windows, including $Z$.

## Why it works

CHECKED. For each difference $(q,s)=a_B-a_{B'}$ of length $H$, delete $|q+s\nabla\phi|\le H\mu^{20}$ inside $Q_0$. A nonempty test implies $|s|\gtrsim H$, so the inverse Lipschitz bound gives diameter $O(\mu^{20})$. Sum over at most $\mu^{-16}$ pairs and use Hölder.

If the window contributes, choose one surviving point. Form the analysis operator on **all** $L^2$, putting the rough cutoff on the input. Its Gram matrix now has smooth amplitude $\chi_\nu^2$. For each pair use the direction of $q+s\nabla\phi$ at that point. In rescaled window coordinates the derivative throughout the window is at least $\delta H\mu^{20}/2\ge N\mu^{-20}/32$. Indeed the errors before rescaling are at most $O(H\delta)+2ZN^2$ with $\delta\le\mu^{50}/2$. Higher derivatives cost $O(H\delta^2)$. Four integrations by parts give $O(\delta^2 N^{-4})$ per off-block entry against $O(N^3)$ entries per row or column. Parseval on the full square gives $O(\delta^2)$ for each diagonal block because $N^2z$ has mesh $1/(D\delta)$. The final inequality uses area $O(\delta^2)$ and bounded overlap.

## Limits

The error paid in $L^1$ bounds the extension error in supremum norm. It gives no relative error on a small coefficient. Dense point families or flat velocity maps can consume the entire frequency set. I did not audit reconstruction of discarded spatial tails.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no direct use. The real Wilson weight supplies no separated modulations or oscillatory phase gradient of this form.
- Fourier restriction in higher dimensions — ARGUED, untested. First compare the volume of the union of resonances with the required level-set error before estimating any Gram matrix.
