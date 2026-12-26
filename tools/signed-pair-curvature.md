---
name: Signed two-spin curvature with quartic row loss
does: Bounds the square of a heat-bath generator while keeping cancellations in its linear interaction term.
use_when: Individual interactions are weak and a row sum of absolute values would be too large.
kind: decay-and-gaps
field: Ising dynamics
status: proved
checked: Codex expanded the two-spin cross term and checked the order of the mixed and row costs by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-spectral-gap-throughout-the-high-temperature-Sherrington-Kirkpatrick-phase-September-24-2026/main.pdf §8, signed curvature lemma and terminal observation gap
found: 2026-12-22
---

## Statement

**PROVED** as an adaptation of Wang's signed method. For $\mu(x)\propto\exp(x^TJx/2+h^Tx)$ on $\{\pm1\}^n$, take $J$ real symmetric with zero diagonal and arbitrary real $h$. Let $P_i$ average spin $i$ conditionally on the others, $H=\sum_i(I-P_i)$, $g_i=(f(x)-f(x^{(i)}))/(2x_i)$ with $x^{(i)}$ the flip, $v_i=\operatorname{sech}^2(h_i+(Jx)_i)$, $a_i=v_i g_i$ and $D=E\sum v_i g_i^2$. Set $U_{ij}=\tanh J_{ij}$, $Q_{ij}=U_{ij}^2$, $r=\max_i\sum_j U_{ij}^4$. For universal $u_0,C>0$, if $\max|U_{ij}|\le u_0$, then for every real $f$
\[
 E(Hf)^2\ge(1-Cr)D-E[a^TUa+C|a|^T Q|a|].
\]
Absolute values and squares in $Q$ are entrywise. A lower bound $\lambda D$ with $\lambda>0$ implies gap at least $\lambda$ in per-site time.

## Why it works

**CHECKED.** Freeze the exterior. Write $a,b$ temporarily for the two means with their mutual bond removed and $u$ for that bond's hyperbolic tangent. The interacting density relative to the product is $(1+uxy)/(1+uab)$. The two gradients are $p+r'(y-b)$ and $s+r'(x-a)$ with the same mixed coefficient. After dividing the cross moment of the two generator summands by $(1-a^2)(1-b^2)$, the coefficient of $r'p$ has numerator
$-ua(1+uab)+u(a+ub)=u^2 b(1-a^2)$
up to a common bounded rational factor. The $r's$ term behaves symmetrically. The remaining coefficients are $-u+O(u^2)$ on $ps$ and $1+O(|u|)$ on $(r')^2$. Restoring $uE[a_i a_j]$ cancels the signed linear term. Absorb mixed terms into $(r')^2$ at cost $O(u^4)(p^2+s^2)$. Product comparison before summation restores the conditional variances even when very small.

## Limits

The $Q$ term remains absolute. For the terminal SK gap the paper controls every small principal submatrix and uses a strong observation to make large variances sparse. I did not rederive those random matrix probability bounds. No explicit usable threshold $u_0$ is supplied by this expansion.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22) · untested as a local diagnostic.** Freeze two links sharing one plaquette, project away gauge directions and differentiate the conditional cross form at zero residual coupling. An uncancelled first-order mixed gradient rules out the quartic saving. A bare large Wilson coupling is outside the small-bond regime and the update gap is a separate quantity.
