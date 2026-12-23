---
name: Clipped covariant trials and one-step persistence
does: Turn a noisy covariant vector with small increments into a lower bound on long correlations.
use_when: An endpoint trial survives normalization and has a positive transfer representation.
kind: decay-and-gaps
field: Mathematical physics
status: proved
checked: none
source: [Zhang's perimeter manuscript](https://github.com/powerofjinbo/wilson-perimeter/blob/38a7c57fc115c9e8701e7adc8912a5fde8c98c05/submission/wilson_perimeter.tex#L84-L151) [Frame estimate](https://github.com/powerofjinbo/wilson-perimeter/blob/38a7c57fc115c9e8701e7adc8912a5fde8c98c05/submission/wilson_perimeter.tex#L218-L238) [Chen's Supplement E](https://github.com/bochencs/pc141-ym-c7-so3-perimeter-bound-slice-exponents/blob/2b1bc91438e31e8df2881c4996d8448f3a98eb3e/PROOF.md#L978-L993) [The last step](https://github.com/bochencs/pc141-ym-c7-so3-perimeter-bound-slice-exponents/blob/2b1bc91438e31e8df2881c4996d8448f3a98eb3e/PROOF.md#L1144-L1163) [2026-12-20 L224–233](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-20-astra63.md#L224-L233)
found: 2026-12-20
---

## Statement

For a stationary pair with orthogonal transport $U$, suppose $\Pr(|Z|\ge h)\ge p>0$, $h>0$, $E|Z'-UZ|^2\le e$. Set $v=Z/\max(h,|Z|)$. If transported correlations $C_n=\langle v,T^nv\rangle$ have $0\le T\le I$, $C_1=E\langle v',Uv\rangle$, then $C_n\ge p(1-e/(2ph^2))^n$ when $e\le2ph^2$.

## Why it works

Clipping is equivariant and $1/h$-Lipschitz. $C_0\ge p$ and $2(C_0-C_1)\le e/h^2$. Apply Jensen to the normalized spectral measure. For signal squared $1/(bL^d)$ and step costs $1/(bL^{d+1}),L/b^2$, balance $1/L+L^{d+1}/b$ at $L\asymp b^{1/(d+2)}$.

## Limits

A matrix frame needs a lower singular-value test. Closing rectangles requires additional reflection estimates. The SO(3) strip variant uses $(2b)^{-1/2}R^{3/2}\lesssim1$.

## Tried on

- Yang–Mills mass gap (2026-12-20): Open as a lower probe. The perimeter result for faithful action and center-trivial loop includes the adjoint, excludes fundamental SU(2). A transporter across the unobserved gap is unavailable to either observer. This gives no neutral trace upper bound.
