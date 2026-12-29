---
name: Detecting a metric jet by its first polarization defect
does: Recover the first differing normal derivative of a conformal metric from a Dirac projector symbol.
use_when: A projection and its transport equation constrain complementary matrix blocks and lower derivatives agree.
kind: rigidity
field: Microlocal analysis and quantum fields
status: proved
checked: Codex checked the gauge scaling, block inversion, first unequal weight and directional test by hand. Hadamard calculus imported.
source: https://doi.org/10.5281/zenodo.25643795 §§1–4, pp. 1–4, Theorems 1–2
found: 2026-12-28
---

## Statement

**PROVED.** Take smooth time-oriented globally hyperbolic four-dimensional collars of the same closed spacelike Cauchy surface with identical induced metric $h$, spin structure, marked orthonormal frames and future normal identification. Use the free massless Dirac field without external connection. A common positive contraction on $L^2(\Sigma;S,dV_h)$ defining a gauge-invariant quasifree Hadamard covariance on both exists iff the normal jets of their normalized metrics $-ds^2+h_i(s)$ agree to every order. Normalize by $dV_{h_i(s)}=dV_h$ with the marked labels transported normally.

If the first difference on the slice is at order $r\ge1$, set $S=\tfrac12 h^{-1}\partial_s^r(h_1-h_2)|_0$, $k=|\xi|_h$, $n=\xi^\sharp/k$, $q=\alpha(n)$ for Hermitian Clifford matrices with $\alpha(v)^2=|v|^2 I$. In the convention $i\partial_s P=[H,P]$, leading symbol $(I+q)/2$, the reference projector difference has symbol at order $-r$
$$
-\frac{(iq)^r}{2^{r+1}k^r}\alpha(Sn-\langle Sn,n\rangle n).
$$
At points where $S\ne0$ some directions detect it.

## Why it works

**PROVED / CHECKED.** Solve $\operatorname{div}_g(X\nabla_gs)=0$, $X=-|ds|_g^2$, with initial value zero and unit normal derivative. The principal form is $\mathrm{diag}(-3X,X,X,X)$ in an adapted frame. The metric $Xg$ makes $s$ unit and harmonic, hence fixes spatial volume. A conformal rescaling by $\Omega^2$ with $\Omega|_\Sigma=1$ cancels in the divergence density by the factors $\Omega^{4-2-2}$.

**CITED** Hadamard projector calculus gives idempotence and transport modulo smoothing, with order-zero Hamiltonian terms using only spatial data in a parallel frame. **CHECKED.** Give $\partial_s^\ell p_{-j}$ weight $j+\ell$. At first unequal weight, idempotence kills the diagonal difference. On the off-diagonal $qB=-Bq$, so inversion of $[kq,B]$ multiplies on the left by $q/(2k)$. Only the time derivative of the preceding coefficient carries the top jet. Iterate from the variation of unit direction $-(Sn)^\perp$. Volume fixes $\operatorname{tr}S=0$, and testing sums of eigenvectors excludes every nonscalar invisible $S$. Equal jets give smoothing difference, sufficient by the same Hadamard calculus.

## Limits

**CHECKED.** Eigenvectors individually miss the defect. Equality of smooth jets allows a perturbation flat at the slice, for example opposite logarithmic stretches by $\pm e^{-1/s^2}$ for $s>0$ only. Analyticity upgrades jet equality to local equality. No conclusion about interacting fields or finite spectral windows.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28), no direct use.** This probes ultraviolet symbols. Even a smoothing change can alter low modes. A transfer estimate depending only on the common symbol fails that test.
- **ARGUED · Lorentzian inverse problems (2026-12-28), open beyond this setting.** With an external connection, first check whether its order-zero term collides with the same jet weight.
