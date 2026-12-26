---
name: Uniform Fourier bounds for a short periodic class channel
does: Compute the scale at which a conjugation-averaged Wilson transfer loses the pairing information of two independent periods.
use_when: A proposed measure-preserving swap is tested on one compact group channel and the length may grow with the coupling.
kind: counterexample
field: Harmonic analysis
status: claimed
checked: Codex by hand, sine diagonalization, uniform bounds, the limiting regimes and the U(1) control. Lean checked the ratio inequality after clearing denominators
source: https://hexagonmath.org/2612.08151v1 §2 for switch motivation only. Derived here in response to the single-bond test in the library entry replica-switch, Tried on.
found: 2026-12-26
---

## Statement

CHECKED by hand here. Take $\beta>0$. Start with the Wilson kernel $\exp(\beta\,\operatorname{Re}\operatorname{tr}(AB^{-1})/2)$ on $\mathrm{SU}(2)$ with Haar probability measure. Restrict the operator to class functions, or equivalently average the two endpoint conjugations independently. Divide by the constant row sum to get $T$. For integers $D\ge1$ put $S_D=\operatorname{Tr}T^D,\ P_D=S_{2D}/S_D^2$. All traces here are **on class functions**.

As $\beta\to\infty$ with $D$ varying,
$$
\begin{array}{ll}
 D/\beta\to0 &: S_D\sim\sqrt{\pi\beta/(2D)},\qquad P_D\sim\sqrt{D/(\pi\beta)},\\
 D/\beta\to c\in(0,\infty) &: S_D\to\Theta(c),\qquad P_D\to\Theta(2c)/\Theta(c)^2,\\
 D/\beta\to\infty &: S_D\to1,\qquad P_D\to1,
\end{array}
\qquad
 \Theta(c)=\sum_{n\ge1}e^{-c(n^2-1)/2}.
$$
For even $D$ the affinity of the direct and swapped laws of two independent opposite-slice pairs is exactly $P_D$. An exact exchange on an invariant event has probability at most $P_D$. With $k$ shared labels drawn as in [label-spectrum](label-spectrum.md), that probability averaged over starts is at most $k/S_D$. Thus even $k=o(\sqrt{\beta/D})$ cannot save the short-period exchange.

## Why it works

CHECKED. Unit quaternions identify $\operatorname{Re}\operatorname{tr}(AB^{-1})/2$ with the Euclidean inner product in four dimensions. At angles $\theta,\phi\in[0,\pi]$ the real parts are $\cos\theta,\cos\phi$. The remaining directions are independent uniform points on the two-sphere, whose dot product is uniform on $[-1,1]$. With reference measure $(2/\pi)\sin^2\phi\,d\phi$, the unnormalized kernel is
$$
 \frac{e^{\beta\cos(\theta-\phi)}-e^{\beta\cos(\theta+\phi)}}{2\beta\sin\theta\sin\phi}
$$
with continuous endpoint values. Write $I_n=(2\pi)^{-1}\int_{-\pi}^{\pi}e^{\beta\cos u}\cos(nu)du$. Odd extension in $\phi$ gives eigenvalues $2I_n/\beta$ on the complete orthonormal system $\sin(n\theta)/\sin\theta,\ n\ge1$. Thus $\lambda_n(T)=I_n/I_1$ and $S_D=\sum_{n\ge1}\lambda_n^D$.

The useful bound is uniform in the Fourier index. Let $r_n=I_{n+1}/I_n$ for $n\ge0$. Then
$$
 e^{-\operatorname{arsinh}((n+1)/\beta)}\le r_n
 \le e^{-\operatorname{arsinh}(n/\beta)}.
$$
To see this, expand the two exponentials of $(\beta/2)e^{\pm iu}$. The sequence $I_n$ on the integers is the convolution of $a_j=(\beta/2)^j/j!$ for $j\ge0$, zero otherwise, with its reversal. Both Toeplitz matrices have nonnegative ordered minors of size two by decreasing adjacent ratios and interval support. Their product does too by the two-row Cauchy–Binet formula on finite intermediate sets, then a limit. Hence the positive $r_n$ decrease. Integrating a derivative gives $1/r_{n-1}-r_n=2n/\beta$ for $n\ge1$. Therefore $1/r_n-r_n\ge2n/\beta$, also true at zero by $I_1<I_0$. This gives the upper bound. Insert the upper bound for $r_{n+1}$ into $1/r_n=2(n+1)/\beta+r_{n+1}$ to get the lower.

For $m=n-1$, summing the logarithmic bounds and using $\operatorname{arsinh}u\ge\frac12\min(u,1)$ gives
$$
 0<\lambda_n^D\le\exp[-(D/4)\min(m^2/\beta,m)].
$$
For $h=\sqrt{D/\beta}\to0$ and $m=\lfloor x/h\rfloor$, both sums of inverse hyperbolic sines, multiplied by $D$, tend to $x^2/2$. Indeed the linear sums differ by $Dm/\beta\to0$ and the largest argument tends to zero. Integrate the step function in $x$ to obtain $hS_D\to\sqrt{\pi/2}$. For $x\ge2,\ h\le1$ the display gives the integrable majorant $e^{-x/8}$.

For fixed indices one needs the exact first correction. In the tilted Haar law of $t=\cos\theta$ with density proportional to $e^{\beta t}\sqrt{1-t^2}$, $\lambda_2=Et$ by the second eigenfunction at the identity. The variable $s=\beta(1-t)$ has density proportional to $e^{-s}\sqrt{s}\sqrt{(2-s/\beta)_+}$ on $s\ge0$, so $\beta(1-\lambda_2)\to3/2$ by dominated convergence. From $\lambda_1=1$ and $\lambda_{n-1}-\lambda_{n+1}=2n\lambda_n/\beta$ for $n\ge2$, induction gives $\beta(1-\lambda_n)\to(n^2-1)/2$. The uniform bound permits dominated summation whenever $D/\beta$ is bounded below. This gives both remaining limits.

For $M=T^{D/2}$ the opposite-slice density is $M(x,y)^2/S_D$. In the geometric mean of the two pairings the four amplitudes are nonnegative. Their integral is the four-step trace of $M$, divided by $S_D^2$. An invariant exchange gives a shared submeasure, bounded in mass by that affinity. The conditional-label operator has norm $1/S_D$.

## Limits

This is one angular channel. Keeping all matrix coefficients instead changes multiplicities. Squaring a kernel and averaging conjugations need not commute. The calculation first restricts the transfer, then forms the periodic law. It supplies neither a marginal of the four-dimensional theory nor a tensor-product estimate. The Fourier-index minors in the proof have a different sign question from the endpoint minors in the coverage report.

## Tried on

- Yang–Mills (2026-12-26) · CHECKED failure of a high-probability switch in this model for even $D=o(\beta)$. The quickest test of a proposed lift is whether its squared half-transfer really induces this channel, with the stated measure and times. At $D/\beta\to\infty$ the obstruction vanishes. No estimate for paired physical boxes follows.
- Compact U(1) (2026-12-26) · CHECKED comparison. For the circular kernel proportional to $e^{\beta\cos(\theta-\phi)}$, Fourier indices are all integers with eigenvalues $I_{|n|}/I_0$. The same ratio bounds start at zero. For $m=|n|$, summing from $0$ to $m-1$ gives the preceding majorant with $m-1$ in place of $m$ for $m\ge1$, and the same Gaussian limit on each half-line. Thus for $D=o(\beta)$, $S_D\sim\sqrt{2\pi\beta/D}$ and $P_D\sim\frac12\sqrt{D/(\pi\beta)}$. For $D/\beta\to\infty$ the displayed majorant controls the sum over $m\ge2$. To treat $m=1$, $s=\beta(1-\cos\theta)$ has density proportional to $e^{-s}s^{-1/2}(2-s/\beta)^{-1/2}$ on $(0,2\beta)$. The part above $\beta$ contributes exponentially little to its first two raw integrals by scaling back to $s/\beta$, and below $\beta$ dominated convergence gives $\beta(1-r_0)\to1/2$. Thus both models pass the long-channel test.
