---
name: A noncentral SU(2) commutator chart with a full trace bound
does: Bound a full power trace using ordered angles and, for state-dependent laws, local overlap.
use_when: A block increment is a product of controlled rotations and an operator norm estimate would overlook multiplicity.
kind: decay-and-gaps
field: Compact group probability and stochastic PDE
status: conditional
checked: CHECKED by hand in the model. Lean checks integer polynomial identities for the chart. The Wilson comparison is open.
source: Local deduction inspired by https://arxiv.org/pdf/2612.36305v1 pp. 29–32 on ordered perturbations. The paper does not claim this result.
found: 2026-12-28
---

## Statement

**CHECKED by hand, new model calculation here.** Write SU(2) as the unit quaternions. Set $I(a)=\cos a+i\sin a$, $J(b)=\cos b+j\sin b$ and $[A,B]=ABA^{-1}B^{-1}$. The step in one slot is
$$g=I(u)[I(a),J(b)]I(-u),\qquad 0<a,b<\pi/2,\quad 0<u<\pi.$$
Take $l\ge1$ slots. All $3l$ angles may be dependent. Assume their joint density relative to the product of uniform interval probabilities is bounded by $B$. Let $P$ on Haar probability $L^2(\mathrm{SU}(2)^l)$ be $Pv(x)=E v(xg)$ with the same step law at every $x$. Composition uses independent draws. With the expectation below for independent uniform $a,b$, put
$$L=\left(E(2\pi\sin^2 a\,\sin^3 b\,\cos b)^{-1/5}\right)^{5/6},\qquad M=(B L^l)^3,\qquad q=1-\frac{1}{256M^4}.$$
For $A=(P^3)^*P^3$ and integers $k\ge1$,
$$0\le \operatorname{Tr} A^k-1\le(M^2-1)q^{k-1},\qquad
|\operatorname{Tr} P^{6k}-1|\le(M^2-1)q^{k-1}.$$
The traces are on the entire group space. No restriction to class functions is made.

**CHECKED extension to state dependence.** Allow any measurable angle densities bounded by $B$ depending on the current state. Require that $P$ preserve Haar. Let $K_v$ be the probability law of the **output** at $v$. Use the maximum of the unit three-sphere distances in the slots. For some integer $N\ge1$ and $\eta>0$ suppose
$$\int\min(dK_v,dK_w)\ge\eta\qquad\text{whenever }\operatorname{dist}(v,w)\le\pi/N.$$
Then both conclusions hold with $q=(2N^2/(2N^2+\eta))^3$. There need be no common component shared by all rows.

## Why it works

**CHECKED · Find a density from three ordered variations.** For $s=\sin a,c=\cos a,t=\sin b,d=\cos b$ the commutator before the last conjugation has coordinates
$$(r,x,y,z)=(1-2s^2t^2,\ 2sct^2,\ -2s^2td,\ 2sctd).$$
Conjugation adds $2u$ to the polar angle $\varphi$ of $(y,z)$. This use of the third variable matters. Tracing just the infinitesimal bracket gives zero. The trace defect of the word itself starts with $2a^2b^2$.

On the unit sphere in four real coordinates the area element is $dr\,dx\,d\varphi$. Indeed the radial graph of $\sqrt{1-r^2-x^2}$ contributes its reciprocal, canceled by the circular fiber radius. Normalize by $2\pi^2$. The map is injective off null boundaries since $x/(1-r)=\cot a$, then $t^2=(1-r)/(2s^2)$, then $\varphi$ fixes $u$. The absolute Jacobian in these coordinates is $16s^2t^3d$. Thus one uniform triple gives Haar density $(2\pi s^2 t^3 d)^{-1}$ on the image and zero outside. Its $L^{6/5}$ norm is $L$ by changing variables back. This is finite since the endpoint singularities have powers $2/5,3/5,1/5<1$. As a normalization check the image is $x>0$ up to null sets and integrating the Jacobian over the parameter box gives $\pi^2$.

The joint Haar density is bounded above by $B$ times the product density. Its $L^{6/5}$ norm is at most $B L^l$. Three convolutions give a density $h$ with $\|h\|_2\le M$. For completeness the Young bound used twice has $1+1/r=1/p+1/q'$ with $(p,q',r)=(6/5,6/5,3/2)$ then $(3/2,6/5,2)$. In the convolution integral split the integrand into $(|f|^p|g|^{q'})^{1/r}$, $|f|^{1-p/r}$ and $|g|^{1-q'/r}$. Apply Hölder, raise to $r$, integrate, and use Haar invariance.

**CHECKED · A density gives a quantitative gap on any compact connected group.** Write $U_gv(x)=v(xg)$. For a mean-zero unit vector set $z=\int h(g)U_gv\,dg$ and $\epsilon=1-\|z\|^2$. The mean squared distance to $z$ under $h$ is $\epsilon$. Hence the closed set $E=\{g:\|U_gv-z\|\le\sqrt{2\epsilon}\}$ has probability at least half under $h$, including when $\epsilon=0$. Its Haar mass is at least $1/(4M^2)$ by Cauchy–Schwarz. Strong continuity follows by approximating $v$ by continuous functions.

Every element of $F=E^{-1}E$ moves $v$ by at most $2\sqrt{2\epsilon}$. Choose a maximal disjoint collection of right translates $Eg_i$. There are $N\le4M^2$ of them and $Fg_i$ cover the group. These sets are compact, hence their finite intersection graph is connected by connectedness of the group. Chain at most $N$ sets from the identity to any $g$. Two points $x,y$ in the same set have $xy^{-1}\in FF^{-1}$. Thus every $g$ is a product of at most $2N$ elements of $F$, and moves $v$ by at most $4N\sqrt{2\epsilon}$. The Haar mean squared displacement is 2, giving $\epsilon\ge1/(16N^2)\ge1/(256M^4)$.

On constants the operator is identity. On their orthogonal complement $P^3$ has norm at most $\sqrt q$ and squared Hilbert–Schmidt norm $\int h^2-1\le M^2-1$ by its integral kernel. For $A^k$ use the largest eigenvalue on this complement and sum the first powers. For $P^{6k}$ use two Hilbert–Schmidt factors $P^3$ and bound the other $2k-2$ factors in operator norm. This accounts for multiplicities without a centrality hypothesis.

**CHECKED · How to restore the estimate with state dependence.** Each step kernel is dominated by $B$ times the uniform-angle convolution kernel. Composing this domination three times still gives $\|P^3\|_{\rm HS}\le M$. For a mean-zero unit vector $f$, set $m(v)=Pf(v)$ and $s(v)=\int|f-m(v)|^2\,dK_v$. Stationarity gives $\int s=1-\|m\|_2^2$ and $\int m=0$. Integrating the squared triangle inequality against the common part of neighboring rows yields
$$\eta |m(v)-m(w)|^2\le 2s(v)+2s(w).$$
For each group element $g$ take an $N$-th root $h$ at distance at most $\pi/N$ from the identity, using a shortest arc in each slot. Join $v$ to $vg$ via $vh^j$. Cauchy–Schwarz along the path costs $N$ and the $N$ edges have identical integrated variance costs by Haar invariance. Thus
$$\eta\int |m(v)-m(vg)|^2\,dv\le4N^2(1-\|m\|_2^2).$$
Averaging $g$ makes the left side $2\eta\|m\|_2^2$. Cube the resulting squared-norm bound for three steps and apply the same trace argument.

## Limits

**CHECKED scope.** [WordChart.lean](../work/2026-12-23/b10/WordChart.lean) checks integer quaternion coordinates, rotation and polynomial determinant arithmetic. [WilsonWord.lean](../work/2026-12-23/b10/WilsonWord.lean) checks the general defect and two rational-axis numerators. The passage to unit real coordinates, Haar integration, packing argument and trace bounds are hand arguments. No stochastic PDE result is assumed. Compare the library's area-trace and central-trace-tail entries, which start with central convolution. Their angular criteria can cover laws singular in these coordinates.

The $L^p$ cutoff for the uniform chart itself is sharp at $p=4/3$ because the integral at $b=0$ then diverges. One cannot substitute a probability of a good chart event for a bound on the whole law. An identity atom mixed with a smooth density preserves an identity component at every finite power. Constants deteriorate with the number of slots.

**CHECKED counterexample to replacing the common law by conditional laws.** In one slot take an antipodally invariant two-coloring $C$ of SU(2) with Haar mass $1/2$ per color. For example split $|\operatorname{Re}v|$ at its median. Given the current state $v$, take the increment density relative to Haar to be
$$4\,\mathbf1_{\{g_i>0\}}\,\mathbf1_{\{C(vg)=C(v)\}},$$
where $g_i$ denotes the $i$ coordinate of the quaternion. The second condition has probability $1/2$, and $g\mapsto-g$ splits that event equally between hemispheres. The column integral is also one by pairing $v$ with $-v$ for fixed output $w=vg$. This kernel preserves Haar. Its angle density is at most $4\cdot 2\pi s^2t^3d\le8\pi$ for every $v$ by the same Jacobian. Yet the mean-zero color sign is fixed by the kernel and its adjoint. The trace of the corresponding $A^k$ is at least two at every power. Even the same chart and uniform upper bounds on each conditional density admit two invariant sectors.

## Tried on

- Yang–Mills (2026-12-28). CHECKED in the model that $2\log\operatorname{Tr} A^k-\log\operatorname{Tr} A^{2k}\le2(M^2-1)q^{k-1}$. The same commutator on U(1) is identity, so there is no density. ARGUED · Test a fixed number of relative holonomies in a physical slab. Check first that the last rotation changes an observable after gauge projection. If it is a gauge transformation, the third coordinate vanishes. Next test for a common increment law or for uniform overlap of nearby output rows. Small rotations concentrating near zero, a growing slot count, or an unbounded dependence cost kill this version. An actual comparison with the Wilson rectangular traces remains open.
