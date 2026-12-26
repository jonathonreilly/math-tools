---
name: Entropy cost of a tanh Stein discrepancy
does: Bounds a nonlinear Gaussian integration-by-parts error by relative entropy with a strict equality test.
use_when: A Gaussian saddle must exclude spurious empirical field laws at a self-consistent variance.
kind: rigidity
field: Probability and spin glasses
status: proved
checked: Codex checked the Jacobian, overlap of the two parameter ranges and equality case by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-spectral-gap-throughout-the-high-temperature-Sherrington-Kirkpatrick-phase-September-24-2026/main.pdf §4, scalar entropy inequality
found: 2026-12-22
---

## Statement

**PROVED.** Let $P$ have finite second moment on $\mathbb R$, $m=\tanh y$, $q=E_Pm^2$, $b=1-q$, $a=E_P[(y-d)m]$. Take $0<j<1$, real $d$ and variance $s>0$ with $s\ge jq$. Then
\[
 D(P\|N(d,s))\ge \frac{j(a-sb)^2}{2s(s+jq)}.
\]
Equality holds precisely for $P=N(d,s)$.

## Why it works

**CHECKED.** With finite entropy set $k=jq/s\in(0,1]$, $B=jb$, $C=ja/s$, $r=1-B$. Push $P$ through $y-u\tanh y$ for $u<1$. The log Jacobian is at least $(1-m^2)\log(1-u)$ by concavity. Hence
\[
 jD-\frac{(C-B)^2}{2(1+k)}
 \ge h(u)-\frac{[C-B-(1+k)u]^2}{2(1+k)},\qquad
 h(u)=u^2/2+B(\log(1-u)+u).
\]
For $u\le r$, $u\ne0$, $h>0$ by the log series for positive $u$ and integration for negative $u$. Moreover $h(r)=\sum_{\ell\ge3}r^\ell/[\ell(\ell-1)]\ge r^3/6$. Clip the optimizing $u=(C-B)/(1+k)$ at $r$. This proves strictness for $C\ne B$ up to, but excluding, $C_1=C_0+\sqrt{(1+k)r^3/3}$ where $C_0=1+kr$.

For $C\ge C_1$, comparing with a Gaussian of variance $E_P(y-d)^2$ and using $E_P(y-d)^2/s\ge C^2/(jk)>1$ gives $2jD\ge C^2/k-1-\log(C^2/k)$. Subtract $(C-B)^2/(1+k)$ to get $F(C)$. At $C_0$, $F\ge-2r^3/3$ and $F'\ge2r/(1+r)$, while $F''\ge1$ for positive arguments. Thus $F(C_1)/r^3\ge-2/3+1/\sqrt3+1/6>0$. When $C=B$ equality means zero divergence. Gaussian integration by parts gives the converse.

## Limits

The variance constraint matters in the second range. The proof uses the special derivative $m'=1-m^2$. I did not check the complete field stability theorem that consumes the inequality.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22) · no direct use.** The single-link response on SU(2) lacks this scalar derivative. First derive the radial response equation including its Jacobian before trying the same transform. A missing transverse term invalidates the entropy price.
