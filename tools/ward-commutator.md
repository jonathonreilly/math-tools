---
name: Relative Dirichlet-form control by a resolvent commutator
does: Control every weighted energy after a small diagonal change without dividing by the smallest nonzero eigenvalue.
use_when: A resolvent is ill-conditioned and entrywise absolute errors would dominate the energy of slow modes.
kind: comparison
field: Spectral theory
status: proved
checked: Derived explicit two-sided constants by conjugating both resolvent factors (Codex, by hand)
source: OpenAI 261 [§7, diagonal reset proposition, final commutator argument](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Absolutely-Continuous-Spectrum-for-Weak-Disorder-Anderson-Models-in-Dimensions-at-Least-Three-September-23-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED with asymptotic constants. CHECKED quantitative version. Let $h$ be an invertible finite complex matrix, $B$ diagonal, $P=\operatorname{diag}\sqrt{p_i},\ p_i>0$. Let

$$
 a=\max(\|PhBP^{-1}\|,\|P^{-1}BhP\|)<1,
 \qquad h'=(h^{-1}-B)^{-1}.
$$

Suppose $0\le b<1,\ 1-b\le p'_i/p_i\le1+b$. For real diagonal $f$ define $D_{h,p}(f)=\frac12\sum_{ij}p_i p_j |h_{ij}|^2(f_i-f_j)^2$. Then

$$
 \frac{(1-b)^2}{(1+a)^4}D_{h,p}
 \le D_{h',p'}\le
 \frac{(1+b)^2}{(1-a)^4}D_{h,p}.
$$

Kernels agree and inverse forms on the common orthogonal complement have the reciprocal bounds.

## Why it works

CHECKED. Twice the energy is $\|P[f,h]P\|_{\rm HS}^2$. Since $[f,B]=0$,

$$
 [f,h']=(I-hB)^{-1}[f,h]\,(I-Bh)^{-1}.
$$

Insert $P,P^{-1}$ so each outside factor has norm at most $1/(1-a)$ and inverse norm at most $1+a$. Reweight by $P'P^{-1}$ on both sides. The smallest positive energy never appears.

PROVED application. With $h=\sqrt t(M-t\operatorname{diag}r)^{-1}$, $M$ real symmetric, $p=\Im r$ bounded above and below by positive constants, changing $r$ by $\zeta$ gives $B=\sqrt t\operatorname{diag}\zeta$. Dissipativity gives $\|h\|=O(t^{-1/2})$, leaving $a,b=O(\|\zeta\|_\infty)$. The reset itself uses the complex entrywise square $h_{ij}^2$ for the derivative, not its modulus.

## Limits

ARGUED. An off-diagonal update creates a new commutator term unless it commutes with the tested potentials. Products of comparison constants need summable losses. I did not audit the scale induction supplying the small reset.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, open and worth testing. In a fixed boundary representation look for a resolvent description in which shifting the plaquette potential commutes with the observable. Test a single layer before blocking. If $B$ acquires a hopping part, or $a$ approaches one under mesh refinement, this estimate gives no uniform comparison. Controlling a Dirichlet form still needs a link to the partition trace.
