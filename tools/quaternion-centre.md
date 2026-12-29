---
name: A common zero for compressed quaternionic multipliers
does: Find a translated radial multiplier sending a nonzero combination of four copies of a real subspace into its orthogonal complement.
use_when: One needs simultaneous orthogonality to every lower mode and an extra vector moment condition.
kind: construction
field: Dirichlet spectral geometry
status: proved
checked: Codex checked the real trace winding normalization and right rotation
source: https://hexagonmath.org/pdf/2612.06842v2 §4, Theorem 4.1, pp. 8–9
found: 2026-12-26
---

## Statement

PROVED for the paper's trial profile. CHECKED here with the same proof for any bounded Lipschitz \(g:[0,\infty)\to\mathbb R\) with \(g(0)=0,\ g(r)>0\) for \(r>0\) and \(g(r)=\gamma>0\) for \(r\ge1\). Let \(\Omega\subset\mathbb R^3\) be bounded open and \(E\subset L^2(\Omega;\mathbb R)\) have finite dimension \(m\ge1\). Identify vectors with imaginary quaternions. Set \(F_A(x)=g(|x-A|)(x-A)/|x-A|\), zero at the center. There exist \(A\) and \(0\ne U\in E\otimes_\mathbb R\mathbb H\) such that \(F_AU\ne0\) and all four components of \(F_AU\) are perpendicular to \(E\). After choosing \(A\) one can also arrange \(\int_\Omega\operatorname{Im}(U)\varphi_A=0\) for any one prescribed real \(L^2\) weight.

## Why it works

Compress left multiplication by \(F_A\) to \(E\otimes\mathbb H\), obtaining a continuous real skew matrix \(M(A)\). Thus \(tI+M(A)\) is invertible for real \(t\ne0\). At large \(|A|=R\), boundedness of the domain gives \(M(A)=-\gamma L_{A/R}+o(1)\) uniformly. If invertible everywhere at \(t=0\), the map on the radius \(R\) sphere in \((t,A)\) extends through the ball in the invertibles. Yet linear interpolation of its skew part to \(-\gamma L_{A/R}\) stays invertible on the sphere, by the equatorial estimate. Smooth the skew family uniformly on the ball first if needed.

CHECKED. The closed form \(\operatorname{tr}(G^{-1}dG)^3\) (wedge cube inside the trace) integrates to zero on an extending map by Stokes. On unit quaternion left multiplication the alternating product on \(i,j,k\) has real part \(-6\). Its real trace on \(m\) copies is \(-24m\), giving absolute integral \(48m\pi^2\), unchanged on the model ellipsoid. Contradiction. Right multiplication by the conjugate phase of \(\int U\varphi_A\) preserves the kernel and makes this integral real. Skip rotation for a zero moment.

## Limits

This is a test-vector construction. The energy estimate still has to be proved. In the paper \(K^2-K=\ell(\ell+1)\) on the spherical sector. Splitting imaginary vectors along the image of real ones under \(K\) reduces the loss to a two-variable square (Lemma 5.3). I did not audit all radial bounds or the equality classification.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED No direct gap estimate. The construction produces competitors for an upper spectral bound. To test a proposed low-mode exclusion one would first need gauge-invariant real coordinates and control of the multiplier energy on the physical space.
- Consecutive Payne–Pólya–Weinberger ratios in higher dimensions (2026-12-26) · ARGUED open. Check that a Clifford representation has noncanceling boundary class and enough commuting rotations to impose the extra moments.
