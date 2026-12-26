---
name: Angular integration by parts for a summed resolvent tail
does: Uses finitely many reference coordinates to turn spectral separation into a square-summable bound for many sources.
use_when: A radial constraint spoils coordinate derivatives but rotations preserve it.
kind: bound
field: Spectral theory of critical dynamics
status: proved
checked: Codex differentiated the angular field, checked the inverse moments and dual norm argument by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Functional-universality-of-critical-SK-autocorrelations-October-5-2026/critical-sk-autocorrelations.pdf §7, (41)–(42) and Gaussian trace convergence
found: 2026-12-22
---

## Statement

**PROVED** for the paper's observed spectral coordinates. **CHECKED** finite-dimensional version. On $\mathbb R^N$ use a smooth positive density proportional to
$L(u)\exp[\phi(|u|^2)-\sum_i d_i u_i^2/2]$ with smooth positive $L$. Fix $m\le\ell<N$ and $R=\sum_{j\le m}u_j^2$. For $a>\ell$, suppose $\min_{j\le m}|d_a-d_j|\ge g_a>0$. Assume a common bound $K$ on $E R^{-4}$, $\max_i E|u_i|^8$ and $E|\nabla\log L|^4$. For any smooth radial $|\theta|\le1$ and smooth compactly supported real vector test $F=(F_a)_{a>\ell}$,
\[
 \left|\sum_{a>\ell}E[\theta F_a u_a]\right|^2
 \le C(m,K)\left(\sum_{a>\ell}g_a^{-2}\right)
 E\sum_{a>\ell}(|F_a|^2+|\nabla F_a|^2).
\]
By density this controls the sum of inverse-form quadratic forms on the sources $\theta u_a$ for the closed energy on the right without its prefactor. It applies to any stronger energy by duality.

## Why it works

**CHECKED.** Use
\[
 V_a=\sum_{j\le m}\frac{u_j}{R(d_a-d_j)}(u_j\partial_a-u_a\partial_j).
\]
It annihilates both radial terms and sends the quadratic log weight to $-u_a$. It has norm at most $g_a^{-1}(1+|u_a|/\sqrt R)$ and divergence bounded by $(m+2)g_a^{-1}|u_a|/R$. Moving it to the test gives $\theta[V_a F_a+F_a\operatorname{div}V_a+F_a V_a\log L]$. The moment assumptions bound $E\sum|\operatorname{div}V_a|^2$ and $\|\sum|V_a|^2\|_2$ by a constant times the displayed sum. A cutoff at $R\sim\epsilon$ has derivative cost dominated by the same integrable divergence bound on $R\le2\epsilon$. Apply Cauchy–Schwarz once in the vector space. Taking the normalized vector of resolvent solutions gives the square root of the entire source trace.

## Limits

Bounded density of the first $m>8$ coordinates suffices for the inverse moment near zero. In SK the paper uses 50 and $g_a\gtrsim a^{2/3}$, giving tail $O(\ell^{-1/3})$. Its transfer from observations needs additional comparison and gradient bounds that I did not fully verify. A sum on specified sources can miss other modes.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22) · open for a spatial slice.** Test tangential derivatives after isolating spatial transverse modes and removing gauge zero modes. For quadratic spatial frequencies the model series is $\sum_{k\ne0}|k|^{-4}$, convergent in three dimensions and logarithmically divergent in four. Test whether the residual score has bounded fourth moment as the cutoff shrinks. Even success on linear sources would leave invariant multi-mode states and a nonabelian low-mode estimate.
