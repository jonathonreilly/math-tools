---
name: Recovering virial pressure from weighted source layers
does: Absorb a cutoff pressure into its matching directional interaction with arbitrarily small relative error.
use_when: A cutoff derivative has the wrong sign and only centered source masses and potential tails are uniform.
kind: multiscale
field: Nonlinear elliptic systems
status: proved
checked: CHECKED by Codex for layer integration, polar probability, exponents and the closing coefficient. Origin regularity and radial existence inputs not audited.
source: https://github.com/openai/math/blob/25d68c071b/preprints/The-Subcritical-Henon-Lane-Emden-Conjecture-September-24-2026/paper.pdf §§2–3, §5.1–5.4, §6
found: 2026-12-22
---

## Statement

**PROVED** Let $n\ge3$, $A,B>-2$, $p,q>0$, $pq>1$. Let $u,v>0$ be continuous on $\mathbb R^n$, $C^2$ off zero and solve $-\Delta u=g=|x|^A v^p$, $-\Delta v=f=|x|^B u^q$ off zero. Put $K(x)=|x|^{2-n}/((n-2)|S^{n-1}|)$, $d\pi=f(x)g(y)K(x-y)dx\,dy$, $D=((x-y)\cdot x/|x|)^2/|x-y|^2$ off null sets. Define
\[
 m=n+3,\quad k=n(m+1),\quad N=k+n+2,\quad
 \eta=[1-(|x|-1)_+^3]_+^N,\quad w=-x\cdot\nabla\eta.
\]
Write $E_f=\int\eta fu$, $E_g=\int\eta gv$, $E=E_f+E_g$ and use $W_f,W_g$ for the same integrals with $w$. For every $\epsilon>0$ there is $C_\epsilon$ depending only on the listed parameters and $\epsilon$ such that
\[
 \frac{W_f}{q+1}+\frac{W_g}{p+1}
 \le(n-2)\int w(x)D\,d\pi+\epsilon E+C_\epsilon .
\]
No bound on total energy at infinity or radial symmetry is assumed.

## Why it works

**PROVED** The potential identities $u=K*g,v=K*f$ give marginals $fu,gv$. At unit radius the source masses satisfy $M_f\gtrsim M_g^q,M_g\gtrsim M_f^p$, giving upper bounds since $pq>1$. Centered dilations and dyadic summation yield $\int_{B_4}(f+g+u+v)\le C$ and $\int_{|x-y|\ge l}K(x-y)(f+g)(y)dy\le Cl^{2-n}$ for $x\in B_2$, $0<l\le1$.

Set $d=\min(1,(2-|x|)_+)$, $l=\delta d^m$, $0<\delta<1/4$. For uniform directions $e$ spread $w$ over a smooth cap centered at $x/|x|$ of chordal radius $\kappa d$, $0<\kappa<1$, normalizing $\mathbb E h_e=w$. Then $h_e\lesssim_\kappa d^{N-n}$ and $|\nabla h_e|\lesssim_\kappa d^{N-n-1}$. Weight each line component $I$ of $\{f>t\}$ by $\inf_I h_e$ if bounded with $|I|\le2\delta\inf_I d$, else zero. Do the same for $g$.

**CHECKED** Short components of length at most $l$ lose at most $C_\kappa\delta d^N$. Longer ones contain a forward or backward half-segment of length $l/2$. Polar integration bounds their probability by $C\int_{B_l(x)} f/(tl^n)$. For $t\ge P d^{-k}$, $P\ge1$, multiplying by the supremum of $h_e$ costs $C_{\kappa,\delta}d^N/P$ since $k-mn=n$. Below that level integrate the cap average, paying $P d^{-k}w\lesssim P$ against $u$. This uses only centered mass bounds.

Apply the [interval inequality](interval-pressure.md) on pairs of parallel lines. Sum its nonnegative terms before subtracting. The endpoint potential for the first source is $(t/|x_\pm|^B)^{1/q}$, within $O(\delta d\,u)$ of $(t/|x|^B)^{1/q}$ on a retained component. Integrating the latter subtracted from $u$ from zero to $f$ gives $fu/(q+1)$. Directional mismatch costs $O(\kappa E)$ by $dw\lesssim\eta$. Weight mismatch on pairs closer than $l$ at either endpoint costs $O_\kappa(\delta E)$, and far pairs cost a constant by the tail estimate. Include the component losses twice, once for mismatches and once for endpoint recovery. Choose $\kappa$ small, then $\delta$ small, then $P$ large.

## Limits

The virial identity for $x\eta$ contributes the opposite directional term with exactly the same coefficient. Localizing costs another $\epsilon E+C_\epsilon$ and controls $|E_f-E_g|$. Absorption requires the strict surplus $(n+B)/(q+1)+(n+A)/(p+1)-(n-2)>0$. The pressure inequality itself needs no surplus. At equality this closing argument stops. **CITED** The reverse-region radial existence statement comes from earlier work.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22).** No direct use seen. A scale variation of the Wilson pressure would need positive pair marginals and a strictly positive surplus after bulk cancellation. In the scale-invariant free model the latter vanishes. Check that coefficient before attempting any slicing.
- **ARGUED · Higher-order Lane–Emden problems (2026-12-22), untested.** Check whether both sources admit exact positive potentials without an added polynomial part. The endpoint step fails if that part is uncontrolled.
