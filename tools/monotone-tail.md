---
name: A monotone correction in a network slope test
does: Turn local tangent improvements with exceptional sites into a quadratic penalty for a nonsmooth network profile.
use_when: Admissible slopes can move toward neighbor averages, but a nonlinear tail remains in the first variation.
kind: bound
field: Spin glasses
status: proved
checked: CHECKED by Codex by symmetrizing over edges and absorbing omitted sites
source: https://hexagonmath.org/2612.07021v1 §5, end of proof of pair estimate
found: 2026-12-26
---

## Statement

PROVED in the source path space. CHECKED sufficient form. Let \(S\) be symmetric stochastic on \(n\) sites, \(|r_x|\le1\), and \(p_x,T_x\) vectors in one real Hilbert space with \(\|p_x\|\le P,\|T_x\|\le B\). Assume \(\langle p_x-p_y,T_x-T_y\rangle\ge0\) on edges. Let \(w=Sp-p\), \(G\) the good sites, \(\rho=1-|G|/n\). Assume \(r_x\) is a fixed linear contraction applied to \(p_x\). With positive \(c,\eta,C\) suppose a gain is at least
\[
\eta\rho+2c\epsilon\, n^{-1}\sum_{x\in G}\langle w_x,w_x-T_x\rangle
-C\epsilon^2\|\mathbf1_Gw\|_{2,n}^2
\]
for \(0<\epsilon<1\), with norm squared averaged over sites. If \(C\epsilon\le c,\ 8c\epsilon PB\le\eta\), this gain is at least
\(\min(c\epsilon,\eta/8)\|(I-S)r\|_{2,n}^2\).

## Why it works

CHECKED. The full average pairing of \(w,T\) equals \(-\sum S_{xy}\langle p_x-p_y,T_x-T_y\rangle/(2n)\le0\). Removing bad sites costs at most \(2PB\rho\). The remaining budget pays \(c\epsilon\|\mathbf1_G w\|^2_{2,n}+\eta\rho/2\). On omitted sites the scalar residual is at most two. In the paper two equal off-diagonal entries on an interval of length one half encode \(r\) isometrically, and the clipped tail is monotone in those entries and the diagonal ones.

## Limits

ARGUED. Both a bad-site gain and an admissible perturbed slope are needed. This step does not supply the uniform tangent bound, the cited Parisi support properties or any spectral gap for \(S\).

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use identified. Slow spatial Fourier profiles have small \(I-S\) residual even with order-one oscillation. A local quadratic penalty alone loses powers of the lattice spacing.
