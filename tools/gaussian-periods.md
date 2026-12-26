---
name: From flat Gaussian averages to exact contour identities
does: Recover vanishing weighted periods from an all-orders cancellation along a real sequence.
use_when: A narrow Gaussian hides poles away from the origin and the integrand also depends analytically on its variance.
kind: rigidity
field: Complex analysis
status: proved
checked: CHECKED by hand including the uniform growth step via a bounded shift on a sequence space.
source: https://hexagonmath.org/2612.08122v1 §2.2, Proposition 2.1 and its proof, recalling the earlier §7 argument
found: 2026-12-26
---

## Statement

CITED and rederived in the paper for a symmetrized risk difference. CHECKED general form. Let $U$ be a connected complex domain containing $[-r,r]$, $r>0$. Let $D(s,z)$ be jointly holomorphic near $\{0\}\times U$, even in $z$ near zero. Suppose for one sequence $s_k\downarrow0$ the integral
$$\int_{-r}^r e^{-z^2/(2s_k)}D(s_k,z)\,dz$$
is $o(s_k^n)$ for every integer $n\ge0$. For each fixed closed piecewise smooth curve $\Gamma$ in $U$ and every sufficiently small complex $s\ne0$,
$$\oint_\Gamma e^{-z^2/(2s)}D(s,z)\,dz=0.$$
Holes in $U$ are allowed. Thus a meromorphic continuation inside a circle with finitely many poles must have zero sum of weighted residues.

## Why it works

CHECKED. Expand $D=\sum s^jD_j$. Starting with $\Psi_0=0$, define $d_j=D_j(0)-\Psi_j'(0)$ and $z\Psi_{j+1}=\Psi_j'-D_j+d_j$. These are holomorphic and odd near zero. For $R_j=\sum_{l\ge0}s^lD_{j+l}-\Psi_j'$ and $w=e^{-z^2/(2s)}$ one has
$$wR_j=w(d_j+sR_{j+1})+s(w\Psi_{j+1})'.$$
Normalize the real integral by $\sqrt{2\pi s}$ to see $d_j=0$ inductively. The endpoints cost an exponentially small term, so flatness passes to $R_{j+1}$.

For the nonformal step, connect zero to the contour and take a relatively compact neighborhood of the resulting compact set in $U$. Cauchy estimates make $(D_j)$ holomorphic there in the norm $\sup_j |u_j|/B^j$ for sufficiently large $B$. The shift $S(u)_j=u_{j+1}$ has norm at most $B$. Solve $\Psi'=D_\bullet+zS\Psi$ with zero initial vector along the path by integrating factor $\exp(-z^2S/2)$. Its coordinates agree with the recursion by Taylor coefficients at zero and analytic continuation. Hence $|\Psi_j|+|\Psi'_j|\le CB^j$ on the contour. The period equals $s^n\oint wR_n$, which tends to zero at fixed $0<|s|<1/B$.

## Limits

CHECKED. Evenness matters. On a domain punctured at $\pm i$, $D=z/(1+z^2)$ gives an identically zero symmetric real integral and a nonzero period around $i$. Analyticity in $s$ excludes arbitrary exponentially small corrections. The radius in $s$ may depend on the path.

## Tried on

- Yang–Mills mass gap (2026-12-26) · ARGUED, failed as a general inference from matching perturbation series. A correction $e^{-1/s}$ times a meromorphic function escapes all powers and breaks joint analyticity. For a proposed exact auxiliary integral, check that its analyticity radius survives the increasing box before looking at residues.
- Scalar Gaussian MMSE identification (2026-12-26) · PROVED application in §2. A simple zero of the tilted transform contributes its weighted derivative with a minus sign. Multiple zeros split at the square-root scale.
