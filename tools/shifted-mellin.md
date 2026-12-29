---
name: Inverting power-series corrections to Fourier–Mellin modes
does: Lifts a triangular coefficient identity to an inverse transform on the punctured disk.
use_when: Holomorphic and antiholomorphic descendants shift both radial powers and angular momenta.
kind: algebraic
field: Conformal probability and Virasoro blocks
status: proved
checked: CHECKED by Codex the triangular reversal, change of indices, contour bounds and normalization in an abstract version.
source: https://arxiv.org/pdf/2612.41188v1 §2 Lemma 2.2, Theorem 2.4 and Prop. 2.6, pp. 14–17
found: 2026-12-26
---

## Statement

**PROVED** for normalized elliptic blocks. **CHECKED** sufficient version abstracted here. Fix $\sigma<0$. Let $H(z;s)=\sum_{m\ge0}h_m(s)z^m$ and $G(z;s)=\sum_{a\ge0}g_a(s)z^a$ have constant terms one, with coefficients holomorphic on a neighborhood of $\Re s\le\sigma$. For each $0<R<1$ require $|h_k(s)|+|g_k(s)|\le C_R R^{-k}$ there. Suppose
$$\sum_{m=0}^A h_m(u-m)g_{A-m}(u-m)=\mathbf1_{A=0}\quad(\Re u\le\sigma).$$
In the source $G$ incorporates the complementary weight $1-s$. Let $\mu$ be a locally finite complex measure on $0<|w|\le r_1<1$ with $\int |w|^{-2\sigma}\,d|\mu|<\infty$. Write $C_j$ for the upward line $\Re s=\sigma+\min(j,0)$. Define
$$M_j(s)=\int w^{-s}\bar w^{-s+j}G(w;s)G(\bar w;s-j)\,\mu(dw).$$
Then, distributionally on $0<|q|<1$,
$$\mu(dq)=\frac{d^2q}{|q|^2}\frac1{2\pi^2 i}
\sum_{j\in\mathbb Z}\int_{C_j} M_j(s)q^s\bar q^{s-j}H(q;s)H(\bar q;s-j)\,ds.$$
Use opposite arguments for conjugate variables. Expand first and sum by **output** angular mode $J=j+m-n$, taking symmetric partial sums in $J$.

## Why it works

**CHECKED.** One way to obtain the hypothesis is to show $VU=I$ on every finite triangular truncation for $U_{rk}=h_{k-r}(u-k)$ and $V_{rk}=g_{k-r}(u-r)$, $0\le r\le k$. Then $(UV)_{0A}$ gives the needed shifted identity. The paper obtains the first product from a CITED finite-level residue identity.

Fix $J$. For output levels $m,n$ and input levels $a,b$ put $u=s+m$, $A=m+a$, $B=n+b$. The powers become $(q/w)^u(\bar q/\bar w)^{u-J}w^A\bar w^B$. Shift from $\Re u=\sigma+\min(m,J+n)$ left to $C_J$. All coefficient arguments stay in their half-plane. After testing on a smooth compact radial annulus and one angular mode, two integrations by parts in $\log|q|$ give integrable decay in imaginary frequency at polynomial level cost. If both radii are bounded by $r<R<1$, the original powers contain $|w|^{-2\sigma+|j|+a+b}|q|^{2\sigma+m+n-|j|}$, where $m+n-|j|\ge-|J|$. At the shifted line the levels all occur on $w$. Both endpoints thus give a geometric bound $(r/R)^{m+n+a+b}|w|^{-2\sigma}$ up to fixed and polynomial factors. Interpolate inside.

At fixed $A,B$ the coefficients factor as the assumed identity at $u$ and at $u-J$. Only level zero survives. Angular integration gives $2\pi$, and Fourier inversion in log radius gives $\pi$ since the frequency is $2\operatorname{Im}u$. Smooth angular partial sums recover general test functions.

## Limits

A crossed pole adds residues. No unrestricted exchange of the spin sum and contour integrals is justified here. I did not reprove the Virasoro estimates, welding identities or degenerate-field limit.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) — No direct use. Fourier–Mellin scaling is suggestive, but a triangular inverse with pole-free coefficient bounds is missing for Wilson transfer data.
- ARGUED · CLE bootstrap for the nonsimple loop regime (2026-12-26) — the paper's §1 discussion names the extension. Check first whether the welded measures admit the same moment and support estimates. Open.
