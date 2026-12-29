---
name: Sine weighting on a harmonic coordinate
does: Eliminates interior gradient concentration from a current bound in rough anisotropic domains.
use_when: Flux can be tested against any interpolation between contacts and the modulus satisfies a weak energy identity.
kind: bound
field: Ginzburg–Landau theory
status: proved
checked: CHECKED here, weak cutoff signs, Young parameter and quartic maximum
source: https://mathpreprints.org/GVBCD.SFRCS/v1.pdf §§2–4, Lemma 4 and Theorem 1(b), pp. 7–10
found: 2026-12-26
---

## Statement

PROVED. In a bounded connected Lipschitz domain in dimensions 1–3 take two positively separated contacts of positive surface measure, insulating remainder with optional Robin part \(R\). Let \(M\) be bounded real symmetric uniformly elliptic, \(\alpha,\beta\) bounded real with \(\beta\ge b_0>0\), \(A\) bounded real, \(D=\nabla-iA\), \(b\) bounded and bounded away from zero positively on \(R\). Assume \(\psi\in H^1,\ |\psi|\le m\), satisfying for all \(H^1\) tests vanishing on both contacts
\[
 \int(Dv)^*MD\psi+\int_R\bar v\psi/b=\int\bar v(\alpha-\beta|\psi|^2)\psi .
\]
Let \(h\) be weakly \(M\)-harmonic with contact traces 0 and 1 and natural zero flux elsewhere, \(G=\int|\nabla h|_M^2,\ J=\Im(\bar\psi MD\psi)\), \(I=\int J\cdot\nabla h\). Then
\[
 |I|\le\frac{\pi m^2 G}{2\sqrt2}+
 \frac{1}{8\sqrt2}\int\sin(\pi h)\,\frac{\alpha_+^2}{\beta}.
\]

## Why it works

CHECKED. Test with \(f(h)\psi,\ f=\sin(\pi\,\cdot)\), and set \(\zeta=m^2-|\psi|^2\). For the mixed term,
\(\int f'(h)\nabla h\cdot M\nabla\zeta\le-\int f''(h)\zeta|\nabla h|_M^2\).
Indeed test harmonicity with \(f'(h)\zeta\) times cutoffs rising linearly from zero near each endpoint. The cutoff derivative times \(f'\) is nonnegative on both strips, so discard it and pass to the limit. Gradients vanish on the endpoint levels. Testing harmonicity with \(f'(h)\) minus its affine interpolant gives \(\int f''(h)|\nabla h|_M^2=-2\pi G\). Thus the weighted kinetic energy is at most \(\int f(h)[\alpha|\psi|^2-\beta|\psi|^4-\pi^2|\nabla h|_M^2|\psi|^2/2]+\pi m^2G\).

Taking the real part after testing with \(i v\psi\) for bounded real \(v\in H^1\) of zero contact traces gives \(\int J\cdot\nabla v=0\). Thus \(w=(1-\cos\pi h)/2\) gives the same flux as \(h\), since \(w-h\) has zero contact traces. Young's inequality for \(|J\cdot\nabla w|\) with kinetic coefficient \(1/(2\sqrt2)\) cancels the negative gradient term. Maximize the quadratic in \(|\psi|^2\).

## Limits

Requires a scalar modulus identity, a current and matching metric. I did not check the dynamic or self-field extensions. This proof does not divide by the modulus, even at its zeros.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. An identical calculation works for an abelian phase. Any gain selective for Wilson SU(2) would need a separate matrix-valued remainder.
