---
name: Denominator of a lifted root at first order
does: Compute exactly when lifting through a ramified power map loses integrality.
use_when: Local contact order is visible but the derivative of a chosen branch can consume the gain.
kind: algebraic
field: Diophantine geometry
status: proved
checked: Codex checked the first-order identity and derived the general power and wild-prime correction.
source: "[Square-root lift](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Erdos-Mollin-Walsh-conjecture-and-gaps-in-powerful-progressions-December-14-2026/build/main.tex#L457-L508) · [Product and polynomial rules](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Beals-conjecture-and-primes-of-order-three-December-14-2026/build/main.tex#L1516-L1547) · [Ramified example](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Absolute-spectral-height-inequalities-on-the-projective-line-December-14-2026/build/main.tex#L317-L338)"
found: 2026-12-26
---

## Statement

PROVED for the square-root case with $p>3$. CHECKED generalization. Let a commutative $\mathbb Q_p$-algebra surject by $\theta$ onto $\mathbb C_p$ with kernel $(\xi)$, $\xi\ne0$, $\xi^2=0$. For two lifts of the same residue put $\partial(a,\tilde a)=\theta((a-\tilde a)/\xi)$. Suppose
$$\eta^m=p^r c,\qquad\tilde\eta^m=(p-\xi)^r\tilde c$$
for integers $m,r\ge1$, with the two pairs of lifts agreeing in residue, $v_p(\theta c)=0$, $v_p(\partial(c,\tilde c))\ge0$ and $v_p(p)=1$. Then
$$v_p(\partial(\eta,\tilde\eta))\ge r/m-1-v_p(m),$$
with equality if $p\nmid r$. If $p\mid r$ the bound improves by at least one.

## Why it works

CHECKED. Every lift of a nonzero residue is invertible, so the annihilator of $\xi$ is exactly its ideal. Take the first-order difference,
$$m(\theta\eta)^{m-1}\partial(\eta,\tilde\eta)=rp^{r-1}\theta c+p^r\partial(c,\tilde c).$$
Use $v_p(\theta\eta)=r/m$ and compare valuations before dividing. For a square root at an odd prime a simple contact gives $-1/2$ and a double contact suffices for integrality.

## Limits

Compatible power identities for the lifts and integral unit variation are essential. In particular a denominator from $m$ cannot simply be dropped. The progression paper uses $\eta^2=1-n^2$ to measure both neighbors of $n$. The Beal paper separately pairs frequencies on a common kernel. I did not run either finite enumeration.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. A jet estimate for real Wilson weights needs a norm and a joint regulator, with no analogous valuation provided.
- Powerful progressions (2026-12-26) · CITED use for distinguishing simple from multiple prime factors. At small ramified primes check the full denominator first.
