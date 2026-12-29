---
name: A sharp joint error for two phase records
does: Separate two individually reproducible binary laws from every common random-phase explanation.
use_when: Each setting can be fitted separately but its marginals constrain the other setting.
kind: counterexample
field: Quantum optics
status: proved
checked: CHECKED by Codex (deriving the half-angle supporting line and all four extremal probability differences).
source: https://hexagonmath.org/2612.07466v1 §§4–5, Table 1 and minimax proof
found: 2026-12-27
---

## Statement

PROVED. Let $0<A<1$, $B=A^2$, $\mu=3/4$. Specify a law of two signs by their two means and product mean, with probabilities $(1+im+jn+ijr)/4$ for $i,j=\pm1$. Target laws are $X=(A\mu,A\mu,B/2)$ and $Y=(0,0,B/2)$. Under a **single** distribution of real phases $x,y$, model $X$ by the averages of $(A\cos x,A\cos y,B\cos x\cos y)$ and $Y$ by the sine version. The smallest maximum of the two total variation errors equals
$$d=A(\mu-z)=B(z^2-1/2)/2,\qquad 1/\sqrt2<z<\mu.$$
The root is unique. Each setting alone admits exact simulation. CHECKED for the entire indicated gain range by the paper's argument.

## Why it works

Write $q,t$ for the unscaled cosine and sine product means and $c$ for the average of the two cosine means. Error below $d$ would force $q<z^2,t>1-z^2$, and the $X$ event $(-,-)$ gives $c>z+A(q-z^2)/2$. With $u=\cos((x+y)/2),v=\cos((x-y)/2)$, expand $\mathbb E(u-zv)^2\ge0$ to get
$$c\le[(1+z^2)(1+q)-(1-z^2)t]/(4z)<z+(1+z^2)(q-z^2)/(4z).$$
CHECKED. The latter slope is at least $1/2$, giving a contradiction. Equal mass at $x=y=\pm\arccos z$ changes the four $X$ probabilities in $++,+-,-+,--$ order by $(0,-d/2,-d/2,d)$ and changes only the $Y$ product by $-2d$. Separately use the four signed axis points of radius $\pi/3$ for $X$ and the two equal phases $\pm\pi/4$ for $Y$.

## Limits

Known gains and a shared law are indispensable. The paper also budgets physical coherent amplitudes. The Maxwell pulse construction and energy calibration were not rechecked.

## Tried on

- Yang–Mills (2026-12-27). ARGUED, open as a diagnostic only. Test a common abelian phase model of two loop records against this inequality. If the records require different gauges or lack the sine and cosine calibration the comparison has no force. A violation alone gives no spectral estimate.
