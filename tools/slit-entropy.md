---
name: A weighted slit-strip bound by harmonic measure
does: Convert an integral bound on two rays into exponential suppression inside a spectral window.
use_when: A holomorphic functional has controlled growth off the real axis but may have many zeros on the tested rays.
kind: bound
field: Modular bootstrap and potential theory
status: proved
checked: Codex checked the entropy sign, slit map critical points and asymptotic tip exponent by hand. Appendix H calculations were not replayed.
source: https://hexagonmath.org/pdf/2611.00174v1 §§6.4–6.6, (6.9), Lemmas 6.3 and 6.7, Proposition 6.4, Appendix C
found: 2026-12-22
---

## Statement

**PROVED** (specialized form of the majorant calculation). Put $s=\operatorname{arsinh}(1)/\pi$, $L(x)=2\pi|x|/3$. Remove the real rays $|x|\ge s$ from $|\Im z|<1/2$ to obtain $D$. Let $F$ be nonzero as a function, bounded and holomorphic in the strip, continuous on its closure. Suppose $|F|\le B$ on its horizontal edges and $\int_{|x|\ge s}|F(x)|e^{NL(x)}dx\le A$, with $A,B,N>0$.

From $z\in D$ let the harmonic measure of the slits be $p$, with conditional density $w(x)$ on the two rays (sum the two lips before normalizing). Then
$$\log |F(z)|\le (1-p)\log B+p\log A+p\int w\log w\,dx-Np\int wL\,dx.$$
For $z=x$ real, $|x|<s$, the last integral satisfies
$$p\int wL\,dt-L(x)=\frac43\int_{|x|}^s\arccos(\sinh(\pi t))\,dt.$$
Here the integration variable on the left denotes a point of the rays. Thus $|F(x)|e^{NL(x)}$ is exponentially small on a fixed inner compact interval if $A,B$ grow subexponentially in $N$.

## Why it works

**CHECKED** Apply the subharmonic bound to $\log |F|$ and Jensen under $w\,dx$ to $|F|e^{NL}/w$. This gives the **plus** entropy integral. Boundary zeros are harmless by truncation of the logarithm from below before taking the limit. Use $z=(2\pi)^{-1}\log((u-1)/(u(u+1)))$ from the upper half-plane, branch zero at $i$. Log differentiation gives simple folds $u=1\pm\sqrt2$. Pushing Poisson measure through a fold produces an integrable inverse square root even after multiplying by its log. The ends have exponential tails. Near $s$ the integrand behaves as $\sqrt{2\sqrt2\pi(s-t)}$, giving the $3/2$ power of distance. I used the paper's harmonic evaluation for the full integral.

**PROVED** In the application the available weight is a Bessel kernel with polynomial losses relative to the exponential. The negative part must carry at least half the weighted mass. The deficit then forbids placing its entire support too far inside. Attaining the slope requires the separate infinite product in §7 and interval estimates.

## Limits

The numerical strip width and linear growth must be matched. Moving the edges beyond the available exponential moment invalidates the estimate. The entropy cost grows near a tip. This is an obstruction to a class of bounds, with no assertion that a physical theory realizes equality.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested. Apply to a candidate linear combination of rectangular traces after subtracting the vacuum and common bulk term. First test bounded continuation and a weighted absolute integral with subexponential cost on a free transfer spectrum. Imaginary time recurrences or an uncancelled vacuum destroy that integral. No modular identity or selective SU(2) input established.
- Sphere packing bounds (2026-12-22) — ARGUED. Test a scaled radial Fourier eigenfunction for an analogue of the edge estimate before searching its zeros.
