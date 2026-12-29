---
name: Fixed delays for a nonlinear Wronskian transform
does: Convert a nonlinear scattering discrepancy into the Fourier transform of a compact Sobolev function with a triangular norm inverse.
use_when: The measured reflection ratio lacks transmission phase, and differentiating a moving transformation kernel loses regularity.
kind: comparison
field: Inverse problems
status: proved
checked: CHECKED by Codex by hand for the determinant, delay support, simplex bound and Volterra inverse.
source: https://doi.org/10.5281/zenodo.25657414 §§4–5, pp. 4–5, Lemma 3 and Thm 4 on p. 6
found: 2026-12-26
---

## Statement

PROVED. On \([a,b]=[-1,1]\) let \(W_1,W_2\) be smooth real functions on the line supported there, bounded by M in \(H^s(\mathbb R)\) for integer \(s\ge2\). Put \(h=W_1-W_2\). Solve \(u_j''+(q^2+W_j)u_j=0\) with left wave \(e^{-iqx}\), right coefficients \(\alpha_j,b_j\) for \(e^{-iqx},e^{iqx}\). Then
\[
 E(q)=\int h u_1 u_2\,dx=\int_{2a-b}^b f(t)e^{-2iqt}\,dt,\quad
 \|f\|_{H^s}\le C\|h\|_{H^s},\qquad \|h\|_2\le C\|f\|_2 ,
\]
uniformly with C depending on M,s and support. On a fixed compact positive real frequency interval \(I\) of nonzero length,
\(\|E\|_{\infty,I}\le C_I\|b_2/\alpha_2-b_1/\alpha_1\|_{\infty,I}\).
The transform extends through zero even though the ratio estimate need only hold on I.

## Why it works

CHECKED. Differentiate \(u_1u_2'-u_1'u_2\), then evaluate on the right to get \(2iq(\alpha_1 b_2-b_1\alpha_2)\). The transfer coefficients are bounded on I by the Volterra series and \(|\alpha_j|\ge1\) by flux. For increments d in that series write
\(\sin(qd)/q=e^{-iqd}\int_0^d e^{2iqv}dv\).
With \(\ell=b-a\), use the fixed simplex \(d_i\ge0,\sum d_i\le\ell\) for each chain. The potential vanishes when a chain overruns the left end. If σ sums both sets of delays then \(t=x-\sigma\in[2a-x,x]\). After changing x to \(t+\sigma\), all functions are translates on the whole line. For orders j,k the Sobolev algebra inequality and simplex volumes cost at most \((C_s M\ell^2)^{j+k}/(j!k!)\) times the norm of h. This keeps the tail below a.

On \([a,b]\), \(f=h+\int_t^b K(x,t)h(x)\,dx\). A convolution of l interval indicators of lengths ≤ℓ is bounded by \(\ell^{l-1}\) for \(l\ge1\). Thus \(|K|\le K_*=(e^{2\max_j\|W_j\|_\infty\ell^2}-1)/\ell\). Ordered integration bounds the operator norm of its l-th iterate by \((K_*\ell)^l/l!\), giving inverse norm ≤ \(e^{K_*\ell}\).

## Limits

An estimate for a pair, with kernel depending on both potentials. Cutting f off at a before the Sobolev bound can create jumps. Analytic continuation is still severely ill-conditioned. I did not verify the optimal sampling constants.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no use seen for Wilson pressure. A scalar ordered Volterra direction and compact delay support would both have to survive gauge integration.
