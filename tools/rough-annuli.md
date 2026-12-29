---
name: Grouping hard annular errors by a jump count
does: Convert Gaussian decay off a controlled number of discontinuities into a square-root times logarithm bound on a triangular form.
use_when: Disjoint annuli have many endpoints per scale and treating the endpoint errors individually costs a full factor of the count.
kind: bound
field: Singular integrals
status: proved
checked: CHECKED by Codex, moment removal, block normalization, heavy groups and summation threshold
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Annular-variation-of-the-triangular-Hilbert-transform-at-the-symmetric-point-October-5-2026/annular-variation.pdf §§7–8 and §1 for the count theorem
found: 2026-12-26
---

## Statement

**PROVED** Use \(\Lambda,\mathcal D\) from [shifted-gaussian](shifted-gaussian.md) and smooth compactly supported inputs. Let \(n\ge1,\ A\ge1,\ c>0,\ I\subset\mathbb Z\) finite. For each output choose by a common finite rectangular step partition functions \(K_k\) and nonnegative integers \(m_k\). Require \(K_k=0\) if \(m_k=0\), \(\sum m_k\le An,\ m_k\le A\sqrt n\), and \(K_k\) to be \(C^1\) off at most \(Am_k\) points with \(|K_k|+|K_k'|\le Ae^{-cz^2}\) there. Assume either the first three moments (orders 0, 1, 2) vanish or all kernels are odd a.e. Then
\[
 |\Lambda_{\sum_{k\in I}\mathcal D_{2^k}K_k}|
 \le C_{A,c}\sqrt n\log(2+n)\prod_v\|G_v\|_3 .
\]

## Why it works

**CHECKED** In the moment case \(U(z)=\frac12\int_{-\infty}^z(z-u)^2 K_k(u)\,du\) also equals the negative right tail. Dividing by a sufficiently wide Gaussian \(g_{3q}\) gives \(f\) with \(f'''\) bounded and of variation \(O(m_k)\). On \(D\le|\xi|<2D\), \(D\ge2\), both \(\sup |D^3\widehat f|\) and \(\int |D^3\widehat f|^2d\xi\) are \(O(m_k/D)\). For the latter translate \(f'''\) by \(1/D\), bound squared \(L^2\) by supremum times \(L^1\) difference, and use Plancherel. The multiplier of the difference has modulus at least \(2\sin(1/2)\). Use direct decay below 2. The coefficients \(D^4\widehat f/\sqrt n\) meet both hypotheses of [shifted-gaussian](shifted-gaussian.md) with measure \(d\xi/D\). Smoothly cutting off at \((2+n)^8\) leaves \(O(\log(2+n))\) blocks. The paper pays the tail using a Gaussian envelope with \(L^5\) error \(O((m_k/(2+n)^8)^{1/5})\).

For odd kernels subtract the first moment times a smooth compactly supported odd \(\varphi\) with first moment one. Write \(\varphi=\sum_{j\ge0}2^{-j}\mathcal D_{2^j}(\varphi-\tfrac12\mathcal D_2\varphi)\) by telescoping. Each shifted difference has three vanishing moments.

## Limits

**PROVED** For at most \(n\) disjoint annuli group endpoints in \([2^k,2^{k+1})\). Pairs in one group have total rescaled separation at most one, with at most two unmatched endpoints. Thus size and ordinary derivative off the jumps stay bounded independently of count. At most \(2\sqrt n\) groups exceed \(\sqrt n\) endpoints. Use a positive envelope there. Together with [mask-switches](mask-switches.md) this bounds the \(L^{3/2}\) norm of the pointwise supremum of sums of up to \(n\) absolute disjoint increments of \(\int F(x+t,y)G(x,y+t)\,dt/t\) by \(C\sqrt n\log(2+n)\|F\|_3\|G\|_3\). Rank grouping gives variation exponent \(r>2\) via \(\sum_{j\ge0}(1+j)2^{j(1/r-1/2)}\). No endpoint \(r=2\) follows. I did not recheck the entire envelope estimate.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) · No direct use seen. The count loss diverges for a growing list of unresolved scales.
- **ARGUED** Endpoint variation (2026-12-26) · Untested. Test orthogonality between rank groups before attempting an \(r=2\) estimate. Removing only the logarithm still leaves a divergent sum.
