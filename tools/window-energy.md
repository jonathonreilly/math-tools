---
name: A weighted window test for periodic trace purity
does: Bound the complete two-period trace ratio from one variance inequality on a sum of boundary predictors.
use_when: Two copies admit a swap test on nested windows and a redraw acts on one boundary at a time.
kind: decay-and-gaps
field: Transfer operators and conditional variance
status: conditional
checked: Codex by hand including a cutoff-dependent binary example, Lean 4.33.1 for scalar identities and final comparison
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000146-inner-product-depth-two-threshold/tex/rerouting.tex#L11-L39 (Poincaré inequality, averaging in steps 2 and 3). Also LIBRARY pairing-projection.md and shell-loss.md. Synthesis here, absent from the paper.
found: 2026-12-22
---

## Statement

CHECKED by hand, conditional on the displayed variance test. Let $T$ be a finite strictly positive real symmetric kernel or a continuous strictly positive symmetric kernel on a compact space with full-support probability measure. Use the periodic law of $D$ consecutive states with density proportional to the product of the $D$ kernels, including the closing edge. Let $D$ be even, $m\ge11$ an integer, $m+1<D/4$. Write
$$B=\frac{\operatorname{Tr} T^{2D}}{(\operatorname{Tr}T^D)^2}.$$

Take two independent circles. Reveal the two windows of radius $i$ about $0,D/2$ on both copies. Denote the density by $p_i$, and by $q_i$ the density after exchanging copies throughout the second window. Use the law $\mu$ with density $(p_{m+1}+q_{m+1})/2$ on the largest windows. Set
$$b_i=\frac{p_i-q_i}{p_i+q_i},\qquad V_i=\|b_i\|_{L^2(\mu)}^2,\qquad 0\le i\le m+1.$$
Shell $i$ comprises all rows at distance exactly $i$ from each of the centers on both copies. Let $D_i=I-\mathbb E_\mu[\,\cdot\mid\text{all other shells}]$.

Put $d=11/m^2$, $x=1+d$, $A_0=0$, $A_1=1$, $A_{j+1}=2xA_j-A_{j-1}$. Use
$$a_i=A_{m+1-i}\quad(1\le i\le m+1),\qquad
c_i=a_i-a_{i+1},\qquad v=\sum_{i=1}^m c_i b_i.$$
Then
$$\boxed{\quad\|v\|^2\le \frac{m^2}{12}\sum_{i=1}^m\|D_i v\|^2
\quad\Longrightarrow\quad 1-B\le V_0\le\frac1{1537}.\quad}$$
Every norm uses $\mu$. Only this $v$ is tested. It has mean zero. A full Poincaré inequality may include shells $0,m+1$ since both residuals on $v$ vanish. Omitting those shells in a test for *all* functions would leave frozen variables.

## Why it works

**1. Keep all modes.** CITED idea from the library's swap projection, CHECKED directly. Under $\mu$, $b_i$ is the conditional mean of the fair sign choosing the two wirings. The restrictions of the two largest-window laws are exactly $p_i,q_i$. Thus the $b_i$ form a martingale, $V_{m+1}\le1$, and $\Delta_i=V_i-V_{i-1}$ is a squared increment. At the centers each unswapped copy contributes $T^{D/2}(u,w)^2/\operatorname{Tr}T^D$. Integrating $\sqrt{p_0 q_0}$ joins four half-period kernels in a cycle. Hence
$$B=\mathbb E_\mu\sqrt{1-b_0^2}\ \ge\ 1-V_0.$$

**2. Move the defect.** CHECKED. All within-window factors cancel between the two wirings in the likelihood ratio. The two complementary arcs contribute kernels $T^{D/2-2i}$ evaluated only at their endpoints. Thus $b_i$ depends only on shell $i$. In particular $D_i v=c_iD_i b_i$. Subtract $(b_{i-1}+b_{i+1})/2$, fixed by the conditional expectation, and use orthogonality of successive increments to get
$$\|D_i b_i\|^2\le(\Delta_i+\Delta_{i+1})/4.$$
The martingale expansion gives, with $S=\sum_{i=1}^m a_i^2\Delta_i$,
$$\|v\|^2=A_m^2 V_0+S,\qquad
4\sum_i\|D_i v\|^2\le\sum_{i=1}^{m+1}(c_{i-1}^2+c_i^2)\Delta_i,$$
where $c_0=c_{m+1}=0$.

**3. Choose weights to cancel the interior cost.** CHECKED. The recurrence preserves $(A_{j+1}-A_j)^2-2dA_j A_{j+1}=1$. Adding neighboring identities gives
$$c_{i-1}^2+c_i^2\le 2+4xd\,a_i^2.$$
The first index omits a nonnegative square. At the last index the left side is $1$. For $C=m^2/12$, $Cxd\le1$ since $m^2\ge121$. The test now yields
$$V_0 A_m^2+S\le Cxd\,S+\tfrac C2(1-V_0).$$

For completeness, $A_m\ge8m$. Put $p(t)=30t+10dt(t^2-1)+d^2t(t^2-1)(t^2-4)$. The residual $2xp(t)-p(t-1)-p(t+1)=2d^3t(t^2-1)(t^2-4)$ is nonnegative at integers $t\ge1$. Starting at two zeros, $30A_t-p(t)$ has nonnegative successive differences by induction. Moreover with $u=m^2-121$,
$$m^4[p(m)-240m]=m(21u^2+4367u+221430)\ge0.$$
Hence $A_m^2\ge768C$, giving $1537 V_0\le1$.

[Lean source](../work/anthropic/b07/WindowChecks.lean) and kernel output cover the invariant, interior square identity, polynomial comparison by induction, coefficient bound, full scalar implication from the summed inequality and the four-shape integer comparison. The probability, Hilbert space argument, summation over shells and conversion to logarithms are hand proofs.

## Limits

CHECKED failure of a shortcut. Take $N$ independent copies of a binary transition with eigenvalues $1,\rho$, $0<\rho<1$. The second eigenvalue of the product stays $\rho$ while $B=[(1+\rho^{2D})/(1+\rho^D)^2]^N$ tends to zero at fixed $D$. Even a good one-copy time gap cannot replace the variance test. The mixture retains the difficulty of distinguishing the two wirings. There is no estimate here of its Wilson variance constant.

## Tried on

- **Yang–Mills (2026-12-22)** — ARGUED, open. Use the four rectangular transfers with successively doubled axes at the same coupling. On each, the inequality gives $-\log B\le1/1536$ and the weights $8,4,2,1$ give $\Phi_2\le15/1536<1/100$. For a first rejection test compute or bound $12(A_m^2 V_0+S)-m^2\sum c_i^2\|D_i b_i\|^2$. A strictly positive value rejects these weights and scale. One can reject without conditional integrations if $12(A_m^2V_0+S)>(m^2/4)\sum c_i^2(\Delta_i+\Delta_{i+1})$. A viable proof must beat the weak U(1) comparison and persist on the required family as the mesh shrinks. The criterion requires even $D$.
- **Binary chain (2026-12-22)** — CHECKED, worked with diverging correlation length. For $D\ge256$ divisible by eight, $m=D/8$, take $T(s,t)=(1+\rho st)/2$ on signs with counting measure, $\rho=1-128/D$. Compare $\mu$ to four independent stationary open segments on the windows. Their internal weights agree. Each wiring adds four factors proportional to $1\pm\rho^g$ with $g=D/2-2(m+1)$, so the ratio of maximum to minimum density relative to this product is at most $[(1+\rho^g)/(1-\rho^g)]^4<4/3$ since $\rho^g\le e^{-31}\le1/32$.

  For this product the sum of single-spin conditional variances has Poincaré constant at most $(1-2\rho/(1+\rho^2))^{-1}$. Indeed a conditional mean at an interior site is $\rho(s_-+s_+)/(1+\rho^2)$, and at an endpoint it is $\rho s_{\rm neighbor}$. Summed total-variation influences into any one site are at most $\eta=2\rho/(1+\rho^2)$. For an update at site $j$, its own oscillation vanishes and oscillation at each other site increases by at most the corresponding influence times the original $j$ oscillation. Averaging over $n$ sites contracts the sum of coordinate oscillations by $1-(1-\eta)/n$ or better. Apply this to each nonconstant eigenfunction of the uniform update and use self-adjointness.

  Each shell contains at most eight spins. Each single-spin conditional variance in expectation is at most the whole shell's by least squares. Changing law costs at most the density ratio above, again by least squares for the mean and the conditional means. Thus $C\le(4/3)8/(1-\eta)\le D^2/768=m^2/12$. This example tests the scaling and constants only.
