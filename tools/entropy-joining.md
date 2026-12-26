---
name: Binary joining with one entropy constraint
does: Minimize the mean symmetrized log-odds cost of two coupled biases using one interior pair and up to two corners.
use_when: Two first moments are fixed but only the average of the two entropies enters the objective.
kind: comparison
field: Information theory
status: proved
checked: CHECKED by Codex by hand on the support certificate, entropy threshold and endpoint masses.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Sharp-binary-information-contraction-on-the-discrete-cube-September-24-2026/main.pdf §3, priced core and exact entropy coverage
found: 2026-12-22
---

## Statement

**PROVED.** Let $H(x)$ be the natural entropy of a sign of mean $x$, $V(x)=\operatorname{atanh}x$. Put $c(x,y)=(x-y)(V(x)-V(y))/4$ in the open square, zero at the two equal corners and $+\infty$ elsewhere on its boundary. Fix $-1<b<a<1$, $m=(a+b)/2$, $d=(a-b)/2$ and $0<e\le[H(a)+H(b)]/2$. Minimize $E c(A,B)$ over all coupled biases in $[-1,1]$ with means $a,b$ and $(E H(A)+E H(B))/2\le e$. Reflect and swap if necessary so $m\ge0$.

* For $e\le(1-m)H(d/(1-m))$, solve $kH(d/k)=e$ on $(d,1-m]$. Use mass $k$ at $(d/k,-d/k)$ and $(1-k\pm m)/2$ at $(\pm1,\pm1)$. Minimum $d V(d/k)$.
* Above this threshold set $x=1-(1-a)/k,\ y=1-(1-b)/k$. Solve $k[H(x)+H(y)]/2=e$ on $[1-m,1]$. Use mass $k$ there and the rest at $(1,1)$. Minimum $k c(x,y)$.

Both formulas coincide at the transition. Equal means allow zero cost by equal corners.

## Why it works

Price the entropy **sum** by $p\ge0$. For an ordered point use $z=\log((1+x)/(1+y)), w=\log((1-y)/(1-x))$, $u=1/(e^z-1),v=1/(e^w-1)$. Divide priced cost by $x-y$ to get $F=(z+w)/8+p\mathcal H$. Here
$$\mathcal H=\tfrac12\sum_{t=z,w}[t/(e^t-1)-\log(1-e^{-t})]+\sum_{i,j\ge1}e^{-iz-jw}/\max(i,j).$$
The series comes from the log expansion with coefficient $1/i+1/j-1/\min(i,j)$. It gives strict convexity for $p>0$. The floors $z\ge z(a,b), w\ge w(a,b)$ are precisely corner nonnegativity. Minimize there.

**CHECKED.** At the minimum set $\gamma_+=F_z/[2u(1+u)]$ and similarly $\gamma_-$ with $w,v$. Adding $\gamma_+(1+2u)+\gamma_-(1+2v)$ makes the gradient zero on the unrestricted quadrant, by $u'=-u(1+u)$. Multiplication by $x-y$ turns these corrections into $\gamma_\pm(2\pm(x+y))$. Subtract the new minimum times $x-y$ to obtain a nonnegative expression also for $x\le y$. It vanishes at the core and every used corner. Averaging certifies optimality over arbitrary laws. Uniqueness and coercivity give continuous optimizer entropy from capacity to zero in the limit, by comparison to nearly opposite endpoints. Symmetry and the floor conditions force $z=w$ or the larger floor active. In the second branch the entropy derivative is $\frac12\log(4/[(1+x)(1+y)])>0$.

## Limits

The minimizer can change individual entropies. Carry any separate constraints outside the minimization. Separate-moment predecessors are CITED in §3. I did not check those references.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, open and worth testing only as a local inequality. For two conditional binary readouts of an SU(2) slab one can bound this cost exactly. First derive a positive coefficient for it in the physical Dirichlet form. If only an auxiliary heat bath supplies the coefficient, or it goes to zero at fixed physical time, the transfer fails. The identity itself holds equally for U(1).
- ARGUED (2026-12-22) · Untested. For multivalued versions of the most informative function problem, test a three-output analogue by checking convexity after dividing out the transported mass.
