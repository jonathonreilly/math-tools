---
name: Spreading a rotation to bound a commutator near the identity
does: Improve the small-ball constant by moving a word through its prefixes, allowing dependent links on shared plaquettes.
use_when: Two SU(2) words each have private factors and a singular comparison loses an inverse power of their commutator.
kind: concentration
field: Compact group probability and lattice gauge theory
status: conditional
checked: CHECKED by hand including the sphere projection and interacting Wilson case. Lean checks the ordered group identity, a scalar comparison and the quaternion formula.
source: Local revision of LIBRARY/tools/commutator-tail.md prompted by ordered perturbations in https://arxiv.org/pdf/2612.36305v1#page=29 pp. 29–32. The Wilson argument is separate.
found: 2026-12-28
---

## Statement

**CHECKED by hand.** For two unit quaternion words $H,G$ let
$$D_*=\tfrac12(1-\operatorname{Re}[H,G])=|\operatorname{Im}H\times\operatorname{Im}G|^2.$$
For each word separately, condition on everything except a nonempty list of private SU(2) factors, used once each in traversal order, so the other word is fixed. Absorb fixed factors and inversions into the list, writing the selected word $X_1\cdots X_n$. Assume a positive continuous conditional density $f$ against product Haar. Write $A_j=X_1\cdots X_j$, $A_0=1$. For a unit imaginary quaternion $b$, weights $\alpha_j\ge0$ summing to one and $|t|\le\pi$, define
$$X'_j=A_{j-1}^{-1}\exp(t\alpha_j b)A_{j-1}X_j,\qquad T_t X=X'.$$
Suppose for each word some such weights, fixed given the exterior, satisfy for all $X,b,t$
$$\log f(T_tX)+\log f(T_{-t}X)-2\log f(X)\ge -L t^2.$$
Use uniform constants $L_H,L_G\ge0$. Put $C_H=1+L_H/2$, $C_G=1+L_G/2$, $R=2 C_H C_G$. For $u,z\ge0$, $0<s<1$,
$$\Pr(D_*\le u)\le\min(1,Ru),\qquad E D_*^{-s}\le R^s/(1-s),\qquad E(-\log D_*-z)_+\le R e^{-z}.$$

* For independent translated densities proportional to $\exp(\kappa_j\operatorname{Re}X_j)$, $0\le\kappa_j\le A$, take $L=A/n$. Thus $C_n=1+A/(2n)$, improving the earlier $1+3A/(4(n-1))$ for $n\ge2$ and retaining $1+A/2$ for $n=1$.
* On a periodic four-dimensional Wilson lattice with periods at least three, normalized Haar links and weight $\exp(\beta\sum_p\operatorname{Re}U_p)$, $\beta\ge0$, select $n$ private geometric links of the word. If at most $r$ selected links lie on any plaquette, take $L=6r\beta/n$. One can always take $r=4$. A straight line has $r=1$. The two sets need no mutual separation.

## Why it works

**CHECKED · Move the endpoint exactly.** The primed prefix is $\exp(t b\sum_{i\le j}\alpha_i)A_j$ by induction. [PrefixMove.lean](../work/PrefixMove.lean) checks the ordered product identity for any displacements in a group. Here the displacements have a common axis and their angles add. The triangular substitution preserves product Haar, and the endpoint becomes $\exp(tb)H$. For the independent law, summing the two log costs cancels the sine terms and loses at most $t^2\sum_j\kappa_j\alpha_j^2$. Equal weights give the claimed cost. For Wilson, at fixed original links a varying plaquette is a product of unit factors. Its scalar part has second derivative bounded in absolute value by $(\sum_{j\in p}\alpha_j)^2$ by differentiating twice. This includes reversed links and fixed translations. The axes in this calculation use the **original** prefixes. Integrating the second derivative symmetrically and using Cauchy–Schwarz costs at most $\beta r\sum_p\sum_{j\in p}\alpha_j^2=6\beta r/n$ at equal weights.

**CHECKED · Average at the point being tested.** Fix a unit imaginary $v$. Project $H$ to $w=HvH^{-1}$ on the unit two-sphere, with density $\rho$ relative to uniform probability. Product Haar projects to uniform probability. The transformation rotates the image by $2t$ and transports the unweighted conditional fiber measure accordingly. More explicitly, use prefixes as product Haar coordinates. The last prefix has a uniform circle fiber above $w$, and the earlier ones remain Haar. All prefixes are translated by fixed group elements. Integrate the arithmetic-geometric mean inequality on that fiber to obtain
$$\tfrac12(\rho(R_{b,2t}w)+\rho(R_{b,-2t}w))\ge e^{-Lt^2/2}\rho(w).$$
Choose $b$ uniformly perpendicular to $w$, set $t=\theta/2$, then integrate $\theta$ with density $\sin\theta/2$ on $[0,\pi]$. Both images are uniform. Since $\cos(\theta/2)\le e^{-\theta^2/8}$ by integrating $\tan x\ge x$,
$$1\ge \rho(w)\int_0^\pi e^{-L\theta^2/8}\tfrac12\sin\theta\,d\theta
\ge \rho(w)\int_0^1 y^{L/2}\,dy=\rho(w)/(1+L/2).$$
Here $y=\cos^2(\theta/2)$. Thus $|\operatorname{Im}H\times v|^2=(1-v\cdot w)/2$ falls below $u$ with probability at most $C_H u$.

**CHECKED · The second word costs only one more sphere bound.** Apply the same cap test for $G$ and a fresh uniform $v$. For fixed $G$ the probability over $v$ is $1-\sqrt{(1-u/|\operatorname{Im}G|^2)_+}$, interpreted as one at a central $G$. Divide by $u$ and use Fatou as $u\downarrow0$ to obtain $E|\operatorname{Im}G|^{-2}\le2C_G$. Condition first for $H$ at $v=\operatorname{Im}G/|\operatorname{Im}G|$ and then average. The tail follows. Compare to a uniform variable on $[0,1/R]$ for the moment, and integrate the exponential tail for the log. The quaternion formula is direct multiplication, with the integer polynomial identity checked in [WilsonWord.lean](../work/WilsonWord.lean).

## Limits

**CHECKED.** For independent Haar words the slope at zero is two. Given $G$, the first cap variable is uniform, and $E|\operatorname{Im}G|^{-2}=2$ by Haar angle density $2\sin^2\theta/\pi$. Thus the power $s<1$ is sharp. With $G=H$ the private-factor requirement fails. The tilt bound concerns positive measures. A signed insertion or a weight depending on the selected links requires a new argument. In U(1) the commutator is identically one.

## Tried on

- Yang–Mills (2026-12-28). CHECKED · On a side-$d$ torus with $d\ge\max(3,1+6\beta)$ use winding lines in directions 1 and 2 based at $(i,i,k,l)$ for all triples. Each link of these lines occurs in just one word. This gives $N=d^3$ tests with $R\le9/2$, improving $49/8$. For any fixed $j$ tests the probability all have $D_*\le1/100$ is at most $(9/200)^j$. Keep the other events in both conditional integrations, then remove the pair. A union bound over $\lceil N/2\rceil$ indices gives at most $2^N(9/200)^{\lceil N/2\rceil}\le 2^{-N}$. No pressure comparison follows from this unweighted probability. ARGUED · Test a proposed positive comparison weight by computing its symmetric log cost along the same substitutions. A cost growing with the cutoff or an inverse power at least one defeats this estimate.
