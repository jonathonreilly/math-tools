---
name: Crossed marginal bounds for a swap defect
does: Bound a fourth-trace loss by four two-point costs and detect when charging the two original pairs alone is too expensive.
use_when: A swap is rare under independent samples but a coupling can make it expensive while preserving both sample laws.
kind: decay-and-gaps
field: Transfer operators and optimal transport, inspired by economic equilibrium
status: conditional
checked: CHECKED here by hand. Lean checked the cleared two-factor inequality and finite example arithmetic only. Wilson uniformity is open.
source: https://hexagonmath.org/2612.09692v2 §6.4 for the idea of pricing a pointwise inequality by fixed marginals. The transfer is derived below. See also LIBRARY slice-affinity-2026-12-26-b03.md, Four-cycle, for the affinity comparison.
found: 2026-12-29
---

## Statement

CHECKED here. Take a strictly positive, continuous real symmetric kernel $K$ on a compact metric space with a full-support probability measure $\lambda$. Write $Z=\int K^2\,d\lambda^2$, $\pi=K^2\lambda^2/Z$, $\mu$ for either marginal of $\pi$, $Q=\mu\otimes\mu$, and $L=1-\operatorname{Tr}(K^4)/Z^2$ with operator powers in the trace. For $u=(x,y),v=(x',y')$ define
$$A=K(x,y)K(x',y'),\quad B=K(x,y')K(x',y),\qquad d=\frac{(A-B)^2}{A^2+B^2}.$$
If integrable charges $h,g$ satisfy **pointwise**
$$d\le h(x,y)+h(x',y')+g(x,y')+g(x',y),$$
then $L\le C=2\pi(h)+2Q(g)$. There exist bounded nonnegative charges with $C\le16L$. In contrast, restricting to $g=0$ can force $C>1/2$ while $L\to0$.

For any continuous $q>0$ one admissible choice is
$$h(x,y)=g(x,y)=\min\left\{1,4\frac{(r-1)^2}{r^2+1}\right\},\qquad r=\frac{K(x,y)}{q(x)q(y)}.$$
No normalization of the trial function is required for validity. The factor 16 uses the specific choice $q=Z^{1/4}\sqrt{d\mu/d\lambda}$.

## Why it works

CHECKED. For two independent samples from $\pi$, exchange $y,y'$ in half the integral. The weight becomes $(A^2+B^2)/(2Z^2)$ against $\lambda^4$, so $\mathbb E d=L$ by expanding the square. Each crossed pair has law $Q$.

Set $F(r)=(r-1)^2/(r^2+1)$. Then $F(rs)\le2(F(r)+F(s))$ for positive factors. Indeed set $t=1-F(r),u=1-F(s),v=1-F(rs)$ and $a=(r^2-1)/(r^2+1), b=(s^2-1)/(s^2+1)$. Then $t^2+a^2=u^2+b^2=1$, $v(1+ab)=tu$, and
$$2(3-2t-2u+v)=(2-t-u)^2+(1-v)(a^2+b^2)+v(a-b)^2.$$
Apply twice in a balanced tree to $A/B$. Trial factors cancel and $F(r^{-1})=F(r)$. Clipping is valid since $d\le1$. An independent check is that $\sqrt{F(r/s)}$ is the $L^2(0,\infty)$ distance between $r e^{-r^2 z}$ and $s e^{-s^2 z}$.

At the specified $q$, $r=k=\sqrt{d\pi/dQ}$. Thus $C\le8\int(k-1)^2dQ=16(1-\int k\,dQ)$. CHECKED the library comparison. In the four-cycle for $1-L$, replace $K$ by $k$ and the base measure by $\mu$. Marginal factors cancel. For fixed $x,y$ the other three factors integrate to a pairing of two unit rows with the operator $k$, of norm at most its Hilbert–Schmidt norm one. Hence $1-L\le\int k\,dQ$.

**Rejection tests.** Every coupling of $u,v$ preserving both direct laws gives a lower bound $\mathbb E d$ on the cost of a direct-only certificate, even with two different direct charges. With $v=(y,x)$, this forces
$$C\ge\mathbb E_\pi\frac{(K(x,y)^2-K(x,x)K(y,y))^2}{K(x,y)^4+K(x,x)^2 K(y,y)^2}.$$
For the mixed certificate the same test requires preserving both crossed laws as well.

**Separation.** Take $n$ uniform points and the all-ones matrix plus the identity. Its matrix eigenvalues are $n+1$ and $1$ with multiplicity $n-1$ for the latter. Then
$$1-L=\frac{(n+1)^4+n-1}{[n(n+3)]^2},\qquad C_{\rm direct}\ge\frac{9(n-1)}{17(n+3)}.$$
The latter follows by reversal off the diagonal. Let $i,j$ count equal pairs among the two direct and the two crossed pairs respectively. Then $d=F(2^{i-j})\le9(i+j)/34$ for $0\le i,j\le2$. Charge $9/34$ per equality. The mixed cost is $(9/34)(8/(n+3)+2/n)$. At $n=4096$ this is below $1/1501$ while every direct cost exceeds $1/2$.

## Limits

The marginal choice of $q$ may demand solving the original estimation problem. The result gives a test for the form of a proof. It supplies no control of Wilson averages. Reversal can be singular, so the pointwise rejection test requires everywhere domination, or a continuous inequality extended from full support. It says nothing against an estimate proved only after averaging. Signed kernels require phase information.

CHECKED by the kernel in [SwapChecks.lean](../work/2026-12-27/b01/SwapChecks.lean) with axiom report. This covers the scalar implication over integers after clearing a common denominator, the nine prices, the three comparisons at 4096 and the four weights. The real identity, integration, spectrum and application are hand arguments.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED, open. For a Wilson half-slab, try $q$ from a shorter slab acting on a positive gauge-invariant boundary function. Measure the two costs under the short periodic law and its product of marginals. A cost above $1/1501$ rejects this choice for the equal budget. For direct-only proposals try reversal first. Another admissible direct coupling is $v=(Jx,Jy)$ where $J$ multiplies spatial links crossing a fixed periodic seam by $-I$ in each slice. This leaves the slab kernel invariant under simultaneous flips by a change of internal links, since every plaquette meets the seam evenly. With $a=K(x,y)$ and $b=K(x,Jy)$ this forces
$$C_{\rm direct}\ge\mathbb E_\pi\frac{(a^2-b^2)^2}{a^4+b^4}\ge1-\frac{\int ab\,d\lambda^2}{Z}.$$
CHECKED by averaging over $y\leftrightarrow Jy$ and using $(a+b)^2(a^2+b^2)\ge a^4+b^4$. This veto alone also works for the order-two element of U(1). A successful bound still needs a group-dependent input.
- Reversible Markov chains (2026-12-29) · CHECKED on the matrix family above. Dividing all rows by $n+1$ gives a stochastic matrix with exactly the same obstruction.
