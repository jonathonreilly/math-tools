---
name: The exact cost of unbiased winding recovery from shifted counts
does: Reduce a minimax problem over all admissible spins to a binary channel and get its sharp growing-volume asymptotic.
use_when: Independent count marks give an exact parity bit and high spins can hide every additional label.
kind: comparison
field: Lattice gauge theory and statistical decision theory
status: conditional
checked: Codex derived the reduction, lower and upper bounds by hand. Lean checked selected finite algebra only. This application is separate from the paper.
source: https://arxiv.org/pdf/2612.37284 §4.1, pp. 35–36 for the multiplier at shift one only. New argument here using count-readout.md and flux-erasure.md.
found: 2026-12-29
---

## Statement

CHECKED by hand. On the cubic spatial torus of side $D\ge3$, label each edge $e$ by any integer $n_e\ge0$ for spin $n_e/2$, requiring an SU(2) invariant at every vertex. Use independent counts given this labeling, at common $\beta>0$ and $c\ge1$. On a single edge set $x=\operatorname{tr}g/2$, and let
\[
 \Pr(L=l\mid n)=
 \frac{\int e^{-(1+c)\beta}[\beta(c+x)]^l\chi_n(g)\,dg/l!}
      {\int e^{\beta(x-1)}\chi_n(g)\,dg}.
\]
Haar measure has mass one and $\chi_n$ is the spin-$n/2$ character. These are the integrated [count laws](count-readout.md), with nonnegative numerator by tensor powers. Write $X_e=n_e\bmod 2$, and $W(X)=(-1)^{\sum_{e\in S}X_e}$ for a plane $S$ of edges crossing one seam perpendicular to axis 1. Put
\[
 R_*=\inf_H\sup_{\mathbf n} E_{\mathbf n}H^2,\qquad
 E_{\mathbf n}H=W(X)\ \text{for every admissible }\mathbf n.
\]
$H$ may use the entire count array. Additional independent randomness cannot help by conditional expectation.

Here is a finite exact formula. Draw $X$ uniformly from the binary edge vectors of even incidence at every vertex. Send each bit independently through a binary symmetric channel with probability $(1-\rho)/2$ of a flip, $\rho=e^{-2c\beta}$, and write $Y$ for its output. With $r=\rho^2$, $A=D^2$,
\[
 I=E\left[E[W\mid Y]^2\right],\qquad R_*=1/I,\qquad
 R_*\le 1+\frac{r^{-A}-1}{D}.
\]
For $Dr\le1/2$ there is a matching lower bound
\[
 R_*\ \ge\ \frac{r^{-A}}D
 \exp[-Dr-2D^2r^2-D^3 r^4-D^4 r^4].
\]
In particular $R_*=(1+o(1))e^{4c\beta D^2}/D$ whenever $D e^{-4c\beta}\to0$, also for varying $D$.

## Why it works

**An exact observation.** The signed generating sum at $-1$ is the coefficient of $e^{-2c\beta}e^{\beta(-x-1)}$. Consequently $E[(-1)^L\mid n]=\rho(-1)^n$. Every admissible input gives even incidence by the action of the central element $-1$. The count parities therefore implement the stated channel exactly. Write $M(y)=E[W\mid Y=y]$. Adding any even subgraph $z$ to $y$ multiplies $M$ by $W(z)$ by translation of the uniform prior. Hence $E[M(Y)\mid X=x]=W(x)I$ and $E[M(Y)^2\mid X=x]=I$. Indeed the second mean is constant and the first follows by averaging against $W$. Thus $M/I$ is unbiased with constant second moment $1/I$. Positivity of $I$ also follows by correlating with a plane parity. The explicit upper bound uses the average over the $D$ disjoint planes of $\rho^{-A}W_S(Y)$, each with conditional mean $W(X)$ by even incidence and second moment $r^{-A}$.

**Why the full counts cannot do better uniformly.** Use the same uniform $X$ and choose $n_e=N+2J_e+X_e$, independently given $X$, with $N$ even, $N\ge2m$, and $J_e$ uniform on $0,\ldots,m-1$. All choices are admissible. Each vertex has even total degree and no label exceeds the sum of the others. Pair strands of distinct legs by repeatedly decrementing the two largest positive labels. The half-total bound persists since every leg at the old half-total must be selected. The product of determinants of the paired spinors is a nonzero invariant polynomial with the specified degrees, realizing the intertwiner.

For fixed $\beta$, at $c=1$ the law of $L-n$ tends in total variation to $\operatorname{Pois}(\beta)$ as $n\to\infty$. Indeed the coefficient of $((1+x)/2)^l$ in the normalized character integral is $2(2l+1)!/[4^l(l-n)!(l+n+2)!]$ for $l\ge n$ and zero below, by the [character calculation](bernstein-seam.md). The successive probability ratio at $l=n+j$ is
\[
 \frac{\beta(2l+3)}{(j+1)(l+n+3)}
 \longrightarrow\frac{\beta}{j+1},\qquad
 \frac{\beta(2l+3)}{(j+1)(l+n+3)}\le\frac{2\beta}{j+1}.
\]
The factorial majorant normalizes the limit. For general $c$ convolution adds an independent $\operatorname{Pois}((c-1)\beta)$ by the binomial expansion. Thus at fixed $D,\beta,c$ one can replace the counts by $N+2J_e+X_e+K_e$ at vanishing joint variation cost, with independent $K_e\sim\operatorname{Pois}(c\beta)$.

Now $Y_e=(X_e+K_e)\bmod2$. Replacing $J_e+\lfloor(X_e+K_e)/2\rfloor$ by a fresh uniform index costs at most $(1+c\beta)/(2m)$ per edge in total variation, by translating a uniform interval conditionally on $X,K$. The resulting observations are just $Y$ with independent extra indices. The quantity $E[E(W\mid L)^2]$ varies by at most four times the joint variation distance. Indeed it equals one minus the minimum squared prediction error with predictions clipped to $[-1,1]$. This avoids a limit exchange for unbounded estimators. Under every prior just constructed, unbiasedness gives $1=E[H E(W\mid L)]$. Cauchy and $m,N\to\infty$ prove $R_*\ge1/I$.

**Sharp cost for growing $D$.** The [single-edge variance comparison](flux-erasure.md) replaces each bit observation by a perfect reveal with probability $r$. Its variance ratio at conditional input probability $\theta$ is
\[
 \frac{4\theta(1-\theta)\rho^2}{1-\rho^2(2\theta-1)^2}\le r.
\]
Hence $I$ is at most the probability that the revealed set contains the support of $a+df$ for some binary vertex function $f$, with $a$ the seam indicator. Indeed an erased odd walk makes the posterior sign zero by toggling. In its absence the potential exists on the erased edges. Complementary potentials have identical supports.

Take a union bound with weight $r^{|\operatorname{supp}(a+df)|}$ and divide the sum over $f$ by two. View $f$ as one length-$D$ bit string $u$ per site of the transverse $D\times D$ torus. In a column let $k(u)$ count charged axial edges, always odd. Factor out $r^A$. Each column now has weight $w(u)=r^{k(u)-1}$. Each transverse bond contributes $r^{d(u,v)}$ for Hamming distance $d$.

Use two edge-disjoint spanning trees of the transverse torus. The first keeps the horizontal edges in every row $j$ except the edge from column $j$ to $j+1$ modulo $D$, then joins rows $j,j+1$ in column $j$ for $0\le j<D-1$. The second uses all vertical edges except the edge between rows $j,j+1$ in column $j$ for every $j$, then the omitted horizontal edges for $0\le j<D-1$. Drop unused bonds and apply Cauchy with measure $\prod w$ to the two tree products. Each squared tree sum is bounded by leaf elimination using
\[
 \tfrac12\sum_u w(u)=\sum_{k\ {\rm odd}}\binom Dk r^{k-1}\le D e^{Dr},\quad
 \max_u\sum_v w(v) r^{2d(u,v)}
 \le 1+2r^2+Dr^4+D^2r^4 .
\]
For the first formula any odd edge pattern has exactly two lifts. For the second, distance at least two contributes at most $(Dr^2)^2$ by the factorial series for $Dr^2\le1$. If $k(u)=1$, only flips of the two endpoints of the charged edge keep $k=1$. All other single flips cost an extra $r^2$. If $k(u)>1$, distances zero and one together cost at most $(1+D)r^2\le1$. There are $A-1$ eliminations. Taking the geometric mean, dividing by two for complementary potentials and using $1+x\le e^x$ gives the stated bound.

## Limits

The worst inputs may have arbitrarily large spin. Fixing a spin cap changes the problem, as the [binary-sector bounds](flux-erasure.md) illustrate. The limiting high-spin experiment is used at each fixed finite geometry before the explicit comparison of geometries. The posterior formula is finite but may be expensive to evaluate. The [thermal spin bound](bernstein-seam.md) excludes substantial mass on these high-spin priors at fixed coupling. The paper supplies a local polynomial identity, with the minimax conclusion derived here.

[Lean](../work/2026-12-23/b18/Minimax.lean) checks the binary variance comparison after clearing denominators, a finite posterior identity, bounded loss, strand pairing inequalities, ratio and plane arithmetic and parts of the tree bound. Log. The limiting experiment, group representation, graph decomposition, tree construction, sums and minimax proof are hand work.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. Worked as a lower bound on any universal center-flux estimator using only positive shifted counts on a cut. A cutoff-independent strategy must exploit prior information about actual transfer weights, tolerate bias, or use other data. First test the proposed estimator on the high-spin mixtures above. An unshifted count sees parity perfectly. This obstruction cannot prove a mass gap or exclude recovery for thermal states.
