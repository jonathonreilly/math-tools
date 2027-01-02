---
name: Return densities for ordered products of Wilson loop commutators
does: Bound a joint density even at simultaneous return, and the full trace of a state-dependent comparison walk, by integrating a two-sided density estimate around a cycle.
use_when: Many long private lines coexist but assuming independence of different lines would be wrong.
kind: decay-and-gaps
field: Compact group probability and lattice gauge theory
status: conditional
checked: CHECKED by hand for the stated Wilson observables and model kernels. Lean checks the prefix identity and scalar budget. No identification with the Wilson partition function.
source: Local deduction from ordered rotations inspired by https://arxiv.org/pdf/2612.36305v1#page=29 pp. 29–32. Compare the library entries line-holonomy-openai-b37 and shared-commutator-trace.
found: 2026-12-28
---

## Statement

**CHECKED by hand · Wilson observable.** On the periodic four-cube of side $D\ge3$ use SU(2) with normalized Haar links and Wilson weight $\exp(\beta\sum_p\operatorname{Re}U_p)$, $\beta>0$, in unit quaternion notation. At the sites $(i,i,j,t)$ take the two positive winding loops $H_{ijt},G_{ijt}$ in directions 1 and 2. Indices run from zero to $D-1$. Let $B_{ijt}$ be the positive direction-4 transporter from $(i,i,j,0)$ to $(i,i,j,t)$, with $B_{ij0}=1$. Form the $D^2$ based words
$$Y_{ij}=\prod_{t=0}^{D-1} B_{ijt}[H_{ijt},G_{ijt}]B_{ijt}^{-1},\qquad [H,G]=HGH^{-1}G^{-1}.$$
Set
$$b=\max(1,\lceil3\pi^2\beta\rceil),\quad r=\lfloor D/b\rfloor,\quad
\delta=(e-1)(1-e^{-1})^{r-1},\quad
E(\ell,k)=4\ell k\delta+2\ell\,2^{2-k}.$$
Assume $r\ge1$, $\delta\le1/2$. Conditional on all direction-3 and direction-4 links, the joint density of $Y$ against product Haar has a continuous version satisfying
$$e^{-E(D^2,D)}\le f_Y(y)\le e^{E(D^2,D)}\quad\text{at every }y.$$
Thus the relative error tends to zero even at simultaneous identity when $D\to\infty$ and $\beta=O(\log D)$. The constants are conservative.

**CHECKED by hand · Model trace.** On Haar $L^2(\mathrm{SU}(2)^\ell)$ take a Markov step $x_i\mapsto x_i[H_i,G_i]$ in each slot. For each current state, the joint input law of the $2\ell$ words must lie between $(1-\delta)^{2\ell}$ and $(1+\delta)^{2\ell}$ times product Haar as measures, measurably in the state. The inputs may be dependent. Fixed or state-dependent conjugations of the commutators are allowed. Write $P$ for the operator. For $k\ge3$,
$$|\log\operatorname{Tr}P^k|\le E(\ell,k),\qquad
|2\log\operatorname{Tr}P^k-\log\operatorname{Tr}P^{2k}|
\le16\ell k\delta+6\ell\,2^{2-k}.$$
The trace is on the entire group space. This estimate permits $\ell$ polynomial in $D$ at $k=D$ and $\beta=O(\log D)$. It needs neither reversibility nor Haar stationarity.

## Why it works

**CHECKED · One line.** No two links of one straight line lie on a plaquette. Condition on every other link. The selected factors are independent, each with density proportional to $\exp(\kappa\operatorname{Re}(aX))$ for some unit $a$, $0\le\kappa\le6\beta$, by adding its six quaternion staples. For a product of $b$ consecutive factors, the [prefix rotation](commutator-tail.md) gives log cost $L=6\beta/b$. Its endpoint density $p$ satisfies
$$p(\exp(tu)w)\,p(\exp(-tu)w)\ \ge\ p(w)^2 e^{-Lt^2},$$
for any unit imaginary $u$ and $|t|\le\pi$. Indeed integrate the square root of the two displaced input densities on the prefix fiber at $w$ and use Cauchy–Schwarz. The endpoint density is smooth by convolution of smooth factors. Taking $t\to0$ gives $(\log p)''\ge-L$ along each unit geodesic. Starting at a maximum and traveling distance at most $\pi$ gives $\min p\ge(\max p)e^{-L\pi^2/2}$, hence $e^{-1}\le p\le e$. This step uses the whole group fiber.

Convolution by each further full block contracts the uniform deviation from one by $1-e^{-1}$, by splitting off density $e^{-1}$ times Haar. Leftovers cannot increase this deviation. Thus the complete conditional line density lies in $[1-\delta,1+\delta]$. Each direction-1 link appears in exactly one of the chosen $H$ lines and each direction-2 link in one $G$ line. For any nonnegative function of the lines, condition on all links except one line and replace its law by the Haar upper or lower bound. The remaining function depends only on the other lines and fixed transports. Repeat. This yields factors $(1\pm\delta)^{2D^3}$ for the full joint law without assuming independence between lines. The law on line products has a continuous density since the last link on each line can be changed to its product by a Haar translation.

**CHECKED · Haar commutator.** For two independent Haar inputs the commutator has central density
$$h(\theta)=\frac{\pi-\theta}{2\sin\theta},\qquad 0<\theta<\pi.$$
Indeed $\sin^2(\theta/2)=|\operatorname{Im}G|^2 U$ with $U$ uniform on $[0,1]$ given $G$, by rotating its axis uniformly with $H$. The density at $z$ of this product is $(2/\pi)(\pi-2\arcsin\sqrt z)$ after integrating against Haar angle density $2\sin^2\phi/\pi$. Change variables back to $\theta$ and divide by Haar angle density. Simultaneous conjugation gives uniform axes. Hence $h\ge1/2$ and $\|h\|_2^2=\pi^2/6$. The first two convolutions give
$$\|h*h-1\|_\infty\le\|h-1\|_2^2=\pi^2/6-1<1.$$
Each further convolution contracts this bound by $1/2$ thanks to the Haar component. Thus $\|h^{*k}-1\|_\infty\le2^{2-k}$. The density is continuous for $k\ge2$ by continuity of translations in $L^2$.

Under product Haar the output has density $\prod_{ij}h^{*D}(y_{ij})$. Use the joint bounds before pushing forward, then $|\log(1\pm s)|\le2s$ for $0\le s\le1/2$. To justify pointwise evaluation for the actual density, uniformly approximate the continuous input density by finite sums of continuous products over the $D^3$ pairs (CITED Stone–Weierstrass). Each weighted pair gives a density dominated in absolute value by a constant times $h$ after conjugation, hence in $L^2$. Convolving at least twice gives continuity. A uniform input approximation error $\epsilon$ costs at most $\epsilon\prod h^{*D}$ on output, so these continuous versions converge uniformly.

**CHECKED · Cycle integral.** In the comparison walk each kernel row is bounded above and below by the corresponding factors times
$$K_0(x,y)=\prod_i h(x_i^{-1}y_i).$$
This gives a Hilbert–Schmidt operator. Pairing two Hilbert–Schmidt factors and using nonnegative kernels evaluates the trace of the power by the cycle integral. No pointwise evaluation on the diagonal of an arbitrary kernel version is needed. For $K_0$ the integral is $h^{*k}(1)^\ell$. Bounding all $k$ rows costs $(1\pm\delta)^{2\ell k}$, giving the stated log bounds. This is where the full multiplicity cost enters.

## Limits

The first assertion concerns an observable of one ordinary Wilson torus. Its $D$ factors per slot all come from that torus. The second concerns the trace of a specified walk. The physical transfer may have additional variables. A two-state factor with eigenvalues $1,s$ independent of the measured words contributes $2\log(1+s^k)-\log(1+s^{2k})\to\log2$ if $k(1-s)\to0$ with $0<s<1$. Thus even perfect knowledge of the measured law leaves a possible obstruction. A reused input line can also invalidate the joint density hypothesis. [PrefixMove.lean](../work/2026-12-23/b10/PrefixMove.lean) checks the ordered group identity and integer cycle budget. The real-measure and trace arguments are hand checks.

## Tried on

- Yang–Mills (2026-12-28). CHECKED · The simultaneous return density is controlled on the Wilson law and the walk passes the pressure test for sufficiently large $D$ at $\ell=D^2$, $k=D$, $\beta=O(\log D)$. On U(1) every commutator is one, the return law is singular and the walk has no finite power trace. ARGUED · For a Wilson comparison, identify exactly what is still integrated when all the return words are fixed. Try a center sign on one input link. Every such word is unchanged, so sensitivity of the residual to that sign must be priced separately. No comparison has been proved.
