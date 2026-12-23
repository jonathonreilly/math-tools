---
name: Hidden entropy of relative frames at a Wilson seam
does: Lower bound two different free-energy errors incurred when discarding or averaging independent gauge frames.
use_when: A change of periodic wiring breaks a symmetry of the reference law while the observed record preserves it.
kind: counterexample
field: Lattice gauge theory
status: claimed
checked: Codex hand derivation here, with the finite quaternion second moment checked by the Lean kernel in Frame.orthogonal
source: https://github.com/zetareticula/yang-mills-vortex/blob/fdc6b11820e2231b6867542af7237f13d4c76e4f/release/yang-mills-v35-r16-flat.tex TeX lines 15179–15214, entropy identity only and https://github.com/wirkung-research/ym4d-all13/blob/326c0bf008ac64d67ca8c31b33cd79485013601d/paper/Wirkung_4D_Yang_Mills_Existence_And_Mass_Gap_All13_2026.tex TeX lines 573–647, quaternion representation only
found: 2026-12-22
---

## Statement

CHECKED by hand. This is an application developed here. Neither paper states this obstruction. For $\beta\ge0$ use SU(2) Wilson action $S=\beta\sum_p(1-\tfrac12\mathrm{Re\,tr}\ U_p)$ on a periodic grid, with one term per geometric plaquette and probability Haar per oriented positive link. Compare either

* two independent boxes of side $D\ge3$ with a box doubled in time only, or
* sixteen such boxes of side $D\ge6$ with the box doubled in all directions.

Identify variables by the link's starting vertex (including the orthant label) and direction. Write $P$ for the product law, $Q$ for the rewired law, $A=S_{\rm new}-S_{\rm old}$, $h=-\log E_P e^{-A}$, and $p$ for the old mean normalized plaquette trace. For any measurable standard Borel record $R$ invariant under separate old-box gauge transformations, even a complete record of the old gauge orbits, put $U_R=E_P A-D_{\rm KL}(P_R\|Q_R)$. Then
$$
 U_R-h\ \ge\ \frac{m}{2}(1+p^2)\log(1+\beta^2/2),\qquad
 m=\begin{cases}
 \lfloor D/3\rfloor^3&\text{time only},\\
 8(\lfloor D/3\rfloor-1)^3&\text{all directions}.
 \end{cases}
$$
In the second case $h=16\log Z(D)-\log Z(2D)$.

There is a second loss if one integrates out the old frames first. Put $a_R=-\log E_P(e^{-A}\mid R)$. Whenever $R$ contains the $m$ old plaquette traces $t_0(e)$ selected in steps 2–3 below, in particular for the full old orbit record,
$$
 E_P a_R-h=D_{\rm KL}(P_R\|Q_R)
 \ \ge\ m\sup_{s\ge0}\{sp-\log b(s)\}\ \ge\ 2mp^2,
\qquad b(s)=\frac2\pi\int_{-1}^1 e^{su}\sqrt{1-u^2}\,du .
$$
This second estimate applies to the Jensen bound on the averaged cost. For the full orbit record the conditional expectation is exactly Haar averaging over the old gauges, by invariance of $P$.

## Why it works

**1. Average the missing variables.** The slack is $E_PA+E_P\log E_P(e^{-A}\mid R)$. Let $g$ be a random old-box gauge transformation independent of the configuration. Invariance of both P and R and conditional Jensen give the lower bound
$$
 E_P\{\log E_g e^{-A(gU)}+E_g A(gU)\}.
$$
Use independent uniform gauges from $\{\pm1,\pm i,\pm j,\pm k\}$ on selected vertices of the time-zero slice of the second box in each temporal pair. This is a subgroup of SU(2).

**2. Identify the only varying plaquettes.** For a positive spatial edge $e=xy$ there, let $B_s$ be its time-zero link in box $s=0,1$, $L_s$ the corresponding last-slice link, $T_s(x)$ the outgoing last temporal link. Put $A_s=T_s(x)^{-1}L_s T_s(y)$. In unit quaternions use $a\cdot b=\tfrac12\mathrm{Re\,tr}(a^{-1}b)$. The two original traces are $t_s=A_s\cdot B_s$. Rewiring exchanges the B's. Old gauges at the second slice send $(A_1,B_1)$ to $(g_x A_1g_y^{-1},g_x B_1g_y^{-1})$. The two new traces sum to
$$
 f_e=A_0\cdot O B_1+B_0\cdot O A_1,\qquad O z=g_x z g_y^{-1}.
$$
The varying part of $-A$ is $\beta\sum f_e$ over edges incident to randomized vertices. In the all-directions case only randomize at spatial coordinates $1,\ldots,D-2$ in each axis. A plaquette crossing a spatial seam uses only 0 and $D-1$ in that coordinate and cannot involve a randomized vertex.

**3. Extract disjoint factors.** On the spatial torus choose edges $x\to x+e_1$ with $x=3(i,j,k)$ for indices from zero to $\lfloor D/3\rfloor-1$. For all directions use $x=(2,2,2)+3(i,j,k)$ with indices from zero to $\lfloor D/3\rfloor-2$ in each of eight pairs. In either case no two selected edges share endpoints or have adjacent endpoints across pairs of edges. Randomize their endpoints and all their nearest neighbors. Condition on the endpoint gauges alone. Every other varying edge has at least one independent unconditioned sign, so its conditional mean vanishes. Jensen inside the exponential retains only the selected edges. The linear mean of each varying edge is zero. Constants cancel in step 1. The surviving gauge integrals factor.

**4. Price one edge.** Its sign is symmetric. Averaging independent left and right basis quaternions gives $E O_{ij}O_{kl}=\delta_{ik}\delta_{jl}/4$. One proof averages $vv^\top$ over the four left multiples of a unit vector, which form an orthonormal basis. For the mixed bilinear identity one must also average on the right. Indeed the average of $Ouv^\top O^\top$ commutes with both left and right multiplication by the quaternion units. Any such map is scalar since its value at 1 commutes with all units. The trace fixes the scalar. The separate finite check in [Frame.lean](../work/2026-12-22/b12/Frame.lean) sums all 16 unsigned choices for each matrix entry pair. Thus $E_g f_e^2=(1+t_0t_1)/2=:v\in[0,1]$. Now
$$
 \log E_g e^{\beta f_e}\ge\log(1+\beta^2v/2)\ge v\log(1+\beta^2/2).
$$
The first inequality uses the even exponential series and the second the chord of the logarithm. Independent old boxes give $E_P v=(1+p^2)/2$. Sum over the matching.

**5. Test what the averaged cost keeps.** CHECKED by hand. The density of $Q_R$ against $P_R$ is $\exp(h-a_R)$, giving the second identity. Under **new** gauges, the old $T_0(x)$ now ends at time zero of box 1. Rotate just that endpoint independently by Haar for each selected $x$. This multiplies $A_0$ on the left while leaving $B_0$ and the other selected traces unchanged. Thus under $Q$ the old $t_0(e)$ have the joint law of independent first coordinates on the unit three-sphere, even though the new plaquettes interact. Under $P$ each has mean $p$. Using $F=s\sum_e t_0(e)$, Jensen on the likelihood gives $D_{\rm KL}(P_R\|Q_R)\ge E_P F-\log E_Q e^F=m(sp-\log b(s))$. Integrating the density by parts gives
$$
 b(s)=\sum_{k\ge0}\frac{s^{2k}}{4^k k!(k+1)!}\le e^{s^2/8}.
$$
Use $(k+1)!\ge2^k$ and $s=4p$.

**6. Take the cutoff limit.** Let $G$ be the logarithm of the Haar integral of $\exp(\beta\sum t)$, divided by the number of plaquettes in the old boxes. By symmetry and convexity, $p=G'(\beta)\ge G(\beta)/\beta\ge0$ for $\beta>0$, with $p(0)=0$. Restrict every link to angular distance at most $0<\theta<\pi/4$ from 1, a ball of mass $c_\theta>0$. Each trace is at least $\cos(4\theta)$ by the triangle inequality. The link-to-plaquette ratio is $2/3$, so
$$
 p\ge\cos(4\theta)+\frac{2}{3\beta}\log c_\theta .
$$
Consequently $p\to1$ uniformly in $D$. Even the second loss per edge diverges. Indeed $b(s)\le e^s\sqrt{2/\pi}\,s^{-3/2}$ for $s>0$ by $\sqrt{1-u^2}\le\sqrt{2(1-u)}$ and extending the resulting gamma integral. First send $\beta$ to infinity with $s$ fixed, then take arbitrarily large $s$.

## Limits

These are lower bounds on errors with the indicated link identification. Neither is a lower bound on $h$. A different coupling of the boxes, relative frame observations or a further entropy subtraction after frame integration changes the problem. A coarser $R$ need not retain the step 5 witnesses. The trivial record makes $a_R=h$, hiding the desired answer in the conditional integral. Only the finite quaternion second moment is kernel-checked (Lean 4.36.0, propext). The status is conservative for the new argument.

## Tried on

- Yang–Mills mass gap (2026-12-22) · CHECKED by hand. Both shortcuts fail on the full old orbit record. The first loss is at least $m/6$ for $\beta\ge1$ by $\log(1+x)\ge x/(1+x)$. The second eventually exceeds $m$ by step 6. The actual $h$ is nonnegative by positive transfer and successive doublings. Neither upper estimate can certify $1/100$ this way.
- Compact U(1) control (2026-12-22) · CHECKED by hand. Use real parts of unit phases for traces and independent uniform angles as gauges. For the same edges $f_e=\mathrm{Re}\big[O(\bar A_0B_1+\bar B_0A_1)\big]$, where the real part is taken after multiplication. The second moment is $1+\mathrm{Re}[(\bar A_0B_0)(\bar A_1B_1)]\in[0,2]$, with mean $1+p^2$ by conjugation symmetry. The chord on $[0,2]$ gives first loss at least $m(1+p^2)\log(1+\beta^2)/2$. In step 5 the independent coordinates are now cosines. Their log moment is at most $s^2/2$ by symmetry, boundedness and $\cosh s\le e^{s^2/2}$, giving second loss at least $mp^2/2$. These losses cannot distinguish mass generation.
