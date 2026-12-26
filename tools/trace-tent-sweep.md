---
name: A conductance bound from traces in sign sectors
does: Convert short-time sector traces and conductance on compatible cuts into a long-time thermal trace bound.
use_when: A quadratic Cheeger estimate loses a small parameter and only a bounded number of low modes can survive.
kind: decay-and-gaps
field: Reversible Markov operators and spectral geometry
status: conditional
checked: Codex by hand, signed sweep and transfer argument, Lean kernel for selected algebra and exact two-state thresholds
source: https://arxiv.org/pdf/2612.40727v1, Lemma 3.12 and Prop. 6.1, pp. 23–24 and 55–56, and https://arxiv.org/pdf/1301.5584, §3, pp. 12–14, antecedents only
found: 2026-12-26
---

## Statement

ARGUED. This is a synthesis. The papers do not state this sector estimate. No priority claim is intended.

Let K be a reversible Markov kernel on a standard probability space (X,μ), acting on real L². Assume the operator is **positive semidefinite**, trace class and has simple eigenvalue 1. Suppose a finite elementary abelian 2-group G acts by measure-preserving transformations commuting with K. The trivial group is allowed. For each character χ with values ±1 let Pχ project onto the functions satisfying f(zx)=χ(z)f(x). Write δχ=1 for the trivial character, 0 otherwise. Take

- an upper bound $b_\chi\ge\operatorname{Tr}(P_\chi K)-\delta_\chi$,
- a positive integer $m_\chi\ge 2b_\chi+\delta_\chi$,
- a number $0\le h_\chi\le1$ such that
$$\int_C K(x,C^c)\,d\mu(x)\ \ge\ h_\chi\,\mu(C)$$
for **every** measurable C of mass in (0,1/2] fixed by ker χ and disjoint from zC whenever χ(z)=−1. Interpret these conditions modulo null sets.

Every eigenvalue in sector χ orthogonal to the constants is at most $q_\chi=1-h_\chi/(5m_\chi)$. For every integer $n\ge0$,
$$\operatorname{Tr} K^{n+1}-1 \le \sum_\chi b_\chi q_\chi^n.$$
One may replace qχ by min(qχ,bχ), with the zeroth power taken as 1. An empty excited sector contributes zero if known to be empty.

## Why it works

CITED. The [rough transport argument](https://arxiv.org/pdf/2612.40727v1#page=55) limits how many orthogonal nonlinear functions can retain norm. The [higher-order Cheeger argument of Kwok, Lau, Lee, Oveis Gharan and Trevisan](https://arxiv.org/pdf/1301.5584#page=12) constructs disjoint tents and integrates distance to their breakpoints. Here the *sum* of the tent retentions is paid by a sector trace. Odd tents preserve a nontrivial real character.

CHECKED by hand. Fix χ, suppress subscripts and take a real, normalized excited eigenfunction f of eigenvalue λ. Write
$$\mathcal E(g)=\langle g,(I-K)g\rangle=\tfrac12\int(g(x)-g(y))^2\,d\nu,\qquad d\nu=d\mu(x)K(x,dy).$$
For trivial χ choose the sign of f so that its positive set has mass ≤1/2. Take g to be its positive part normalized in L². This is possible by centering. Positivity preservation gives $\lambda\|f_+\|^2=\langle f_+,Kf\rangle\le\langle f_+,Kf_+\rangle$. For nontrivial χ take g=f. Its two sign sets are interchanged. In both cases $\|g\|_2=1$, $E=\mathcal E(g)\le1-\lambda$, and every nonempty strict positive or negative superlevel set (threshold positive in magnitude) is an admissible cut if it has positive mass.

**Pay for the tents.** Fix $s>2E/m$. Starting at a=0, increase t until the function
$$u_{a,t}(v)=\operatorname{sgn}(v)\max(0,\min(|v|-a,t-|v|))$$
evaluated at g has squared norm s. Stop instead if $\int(|g|-a)_+^2\,d\mu\le s$. Continuity and the limit as t tends to infinity follow by domination by $|g|^2$ for the squared tents. On completing a tent restart at a=t. All the resulting functions belong to the sector. The vector of tents is continuous piecewise linear with speed at most one, since the active intervals have disjoint interiors. The sum of their energies is thus at most E.

If m tents finish, normalize each by $\sqrt{s}$, giving orthonormal $v_i$. Put $r=\sum_i\langle v_i,Kv_i\rangle$. Bessel applied to an eigenbasis bounds the excited contribution by b, using nonnegativity of the eigenvalues. In the trivial sector the constant contribution is at most $\mu(g>0)\le1/2$ by Bessel applied to the support indicator. In other sectors it vanishes. Consequently
$$2r\le2b+\delta\le m,\qquad s(m-r)\le E,$$
contradicting $ms>2E$. Thus zero and the completed right endpoints form a set S of at most m points. For $d(v)=\operatorname{dist}(|v|,S)$, each completed band costs s and the last tail costs at most s. Hence $\int d(g)^2\,d\mu\le ms$.

**Sweep both signs.** Set $F(v)=\int_0^v d(w)\,dw$. On the interval from zero to $|v|$, split at the centers, adding the last endpoint as an artificial center if needed. This only decreases the distance. Each piece of length L contributes at least $L^2/4$, so $|F(v)|\ge v^2/(4m)$ by Cauchy–Schwarz. Also $|F(v)|\le v^2/2$. Integrate the cut inequality over the positive levels of F(g) and of −F(g). Reversibility makes the two directions of each crossing equal. Since the absolute difference is the sum of the differences in the two parts taken in absolute value,
$$\frac{h}{4m}\le h\int |F(g)|\,d\mu\le\tfrac12\int |F(g(x))-F(g(y))|\,d\nu.$$
For endpoints v,w, write $u=|v-w|$. The distance function is 1-Lipschitz. Integrating the smaller of its two endpoint upper cones gives
$$|F(v)-F(w)|\le \tfrac u2(d(v)+d(w))+\tfrac14\big(u^2-(d(v)-d(w))^2\big).$$
Using Cauchy–Schwarz and the two marginals of ν, the last double integral including its factor 1/2 is at most $\sqrt{Ems/2}+E/4$. Now let s decrease to $2E/m$ in this scalar bound. No limiting set of centers is needed. Thus $h\le5mE\le5m(1-\lambda)$. Summing $\lambda^{n+1}\le q^n\lambda$ over excited eigenvalues proves the trace assertion.

## Limits

Positive semidefiniteness pays for the trace bound. Positivity preservation pays for truncation. The two assumptions do different work. Odd tents require a sign action. A generic complex character lacks that property. The result can lose to ordinary Cheeger when m is large.

CHECKED. Holding the trace bounded alone fails on two states as the off-diagonal probability decreases to zero. Conductance alone fails for $K=(I+\Pi)/2$ on N uniform points with Π averaging. Every admissible cut has conductance ≥1/4, but the excited trace at power n+1 equals $(N-1)2^{-(n+1)}$. No fixed power handles unbounded N.

CHECKED. With two uniform states and off-diagonal probability 1/10, the eigenvalues are 1 and 4/5. Using the trace ratio B below gives $B=81/41$, $b=40/41$, m=3, h=1/10 for the trivial group. At n=1200 the bound with q=149/150 is ≤1/3000. The ordinary Cheeger bound with q=199/200 and the same b exceeds 1/3000. This tests the estimates, not the true relaxation time. With the swap symmetry the two trace fractions are 5/9 and 4/9. The bounds on the excited traces become 4/41 and 36/41, with m=2 valid in each. The even sector actually contains just constants.

CHECKED. [Lean source](../work/2026-12-25/b10/Checks.lean) and kernel output cover selected finite identities, inequalities, sums and the two integer power comparisons. The spectral, measure-theoretic and transfer arguments above and below are hand calculations. No Wilson hypothesis is formalized.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Open. Use each of the four rectangular boxes obtained just before successively doubling one side of a D-cube. Hold the other three sides fixed during each doubling. Suppose that at a common coupling $Z(L)=\operatorname{Tr}T^L$ in that direction. Take $D=t(n+1)$, $A=T^t$ positive semidefinite and trace class with a symmetric nonnegative kernel and simple top eigenvalue a>0 with strictly positive normalized eigenfunction ψ. Assume a measure-preserving sign group commuting with A, for example spatial center flips if verified. Then ψ is invariant. Ground-state conjugation $Kf=A(\psi f)/(a\psi)$ gives a reversible kernel with measure $\psi^2\,dx$ and the required spectrum. The trivial group always works.

  CHECKED algebraically. The short periods t and 2t use these **same spatial sides**. Put
  $$B=\frac{Z(t)^2}{Z(2t)},\qquad
  w_\chi=\frac{\sum_{z\in G}\chi(z)\operatorname{Tr}(U_z A)}{|G|Z(t)},\qquad b_\chi=B w_\chi-\delta_\chi,$$
  where $U_z$ acts by pullback. The numerator divided by group order is the trace of $P_\chi A$. Writing $S=\operatorname{Tr}K$, one has $B=S^2/\operatorname{Tr}K^2\ge S$. This verifies the b bounds without knowing a. If the sum in the statement is at most 1/3000 on **each** rectangle, then
  $$2\log Z(D)-\log Z(2D)=2\log\operatorname{Tr}K^{n+1}-\log\operatorname{Tr}K^{2n+2}\le1/1500.$$
  The normalized vacuum contributes 1 to the second trace. The four differences telescope with weights 8,4,2,1, giving $16\log Z(D^4)-\log Z((2D)^4)\le1/100$, where the last two Z arguments denote boxes.

  ARGUED. For a fixed physical box and fixed n, t must grow as the mesh shrinks. First try to disprove the proposed h using a single compatible cut, such as a sign of a smeared winding loop in a charged sector. The cut probability uses the ground-state measure. Periodic short-time data alone do not supply it. A near-invariant neutral cut also kills the test. A sign subgroup exists in U(1) too. Uniform success would require additional dynamics distinguishing the nonabelian theory. No such input or uniform short-period trace bound was established.

- Dimension-free log-concave Poincaré bounds (2026-12-26). CHECKED negative control for the [KLS problem](https://arxiv.org/abs/2610.05474), for which proofs have already been announced. A trace argument independent of dimension would first have to survive the Gaussian product case. At fixed Ornstein–Uhlenbeck correlation ρ in (0,1) the trace is $(1-\rho)^{-d}$ by the Hermite expansion, already fatal to a dimension-free full-trace premise.
