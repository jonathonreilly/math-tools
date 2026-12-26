---
name: Volume-preserving reshaping of graded supports
does: Prescribes one small simplex intercept while preserving every graded dimension and pulling back jet surjectivity.
use_when: A graded series fits a simplex of the right volume but wrong aspect ratio, possibly in characteristic two.
kind: algebraic
field: Algebraic geometry
status: proved
checked: Codex checked the two branch weights, primitive width interval and formal minor argument by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Maximal-Multipoint-Seshadri-Constants-in-Higher-Dimensions-October-5-2026/main.pdf §§2–4, Prop. 4.1 | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Maximal-multipoint-Seshadri-constants-in-positive-characteristic-October-5-2026/seshadri-positive-characteristic.pdf §§2–4, Prop. 4.1 and formal jet transfer
found: 2026-12-26
---

## Statement

**PROVED.** Over an algebraically closed field put $\Delta(a)=\{x\ge0:\sum x_i/a_i\le1\}$ for positive real intercepts. Take $n\ge2$, finite sets $S_N\subset N\Delta(A,B,a_3,\ldots,a_n)\cap\mathbb Z^n$ for $N\ge1$ with $S_N+S_M\subset S_{N+M}$. Put $H=AB$, $d=\max(3/A,2/B)$. If $0<w<1/(16d)$ one can replace $(A,B)$ by $(w,H/w)$ and obtain graded sets $S'_N$ with $|S'_N|=|S_N|$. For every $N,r\ge1,m\ge0$, if the span of monomials with exponents in $S'_N$ realizes all jets modulo maximal ideals to power $m+1$ at some $r$ distinct torus points, the old span does too, possibly at different points.

## Why it works

Hold remaining exponents $\gamma$ fixed and work at scale $\kappa=N-\sum_{i\ge3}\gamma_i/a_i$. Write $W=dH$, $c=1/d$, $T=d^2H$, $t>T$, $a=Wt/(1+t)$, $b=W/(1+t)$. Use the node $g=y^2+xy-x^3=\xi\eta$. The roots of $Z^2+Z-x$ lifting $0,-1$ give the two linear-in-$y$ factors $y-xZ$, even in characteristic two. Take least exponents ordered by $(\alpha+t\beta,\beta)$ in $(\xi,\eta)$. After dividing by $g^e$ maximally, substitution $x=v(v+1),y=vx$ leaves a nonzero polynomial of degree $\le W(\kappa-ed)$. Its orders at $0,-1$ sum to at least $(1+1/t)$ times the residual least weight. Restore $(e,e)$ to get containment in $\kappa\operatorname{conv}\{0,(a,0),(c,c),(0,b)\}$.

Shear to $(\alpha-\beta,\beta)$ and compress columns by taking **all attained orders** at $1$. This gives the triangle $(-b,0),(a,0),(0,c)$ before scaling. Set $R=H/w$, $a_0=WT/(1+T)$, $j$ the largest power of two $\le R/(2W)$. Choose odd $i$ in $(d(R-jW),d(R-ja_0))$, of length $jT/(1+T)>2$, and set $a=(R-i/d)/j$ to fix $t$. Use $\det((i,j),\cdot)$ as height in unimodular coordinates. Height range $R$ and area $H/2$ give maximum width $w$. Compress horizontally then vertically to get the desired simplex.

**CHECKED.** Elimination gives as many distinct orders as dimensions, and products add orders. Each finite adapted basis admits common positive integral weights exposing its least terms (perturb ties, clear denominators). Substitute $z_i=s^{\lambda_i}(Q_i+\delta_i)$ in the changed variables and $U+\delta$ for unchanged variables modulo $(\delta)^{m+1}$. Divide each column by its leading scalar and power of $s$. A surjective minor at $s=0$ stays nonzero over $k((s))$. Smooth jet dimensions identify the target and force distinct centres. Openness supplies points in the original dense torus.

## Limits

A compressed row can have holes, e.g. $1,z^p$ in characteristic $p$ give orders $0,p$. Fix the order and lattice maps across degrees. Only the exposing weights can depend on the finite test. I did not check all global flag and positivity inputs.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED.** No direct use. Degeneration preserves a nonzero minor without any uniform conditioning estimate.
- SHGH (2026-12-26) — **ARGUED, untested.** Compare the target support with a staircase for unequal jets. The small-intercept restriction is an immediate test at low point counts.

