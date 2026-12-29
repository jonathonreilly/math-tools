---
name: Smooth mass selection with bounded Fisher sensitivity
does: Represent loss of local concentration under averaging by a bounded bilinear pairing with smooth inputs.
use_when: Exact empirical weights have infinite Fisher cost at empty coordinates and a hard maximizing center is discontinuous.
kind: multiscale
field: Geometric analysis on discrete groups
status: proved
checked: Codex checked the null-label and product derivative estimates, the averaging inequality and the dependence on the word metric.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-l1-Bass-Conjecture-for-Discrete-Groups-October-5-2026/l1-bass-conjecture.pdf §4 spatial summaries, selector estimates and original-radius prediction
found: 2026-12-28
---

## Statement

**PROVED.** Use a finitely generated group with a fixed left invariant word metric \(d\), \(r\ge1,\ 0<\epsilon\le10^{-3}\) and finitely supported probabilities \(P\). Put \(\chi_r(t)=\min(1,(2-t/r)_+)\), \(E_y(P)=\sum_x P_x\chi_r(d(x,y))\), \(\phi_r=(\max_y E_y-.8)_+\). For \(r'=6r\) or \(r'=r\) there are equivariant subprobabilities \(A(P)\) on centers and \(L(P)\) on auxiliary labels, with a fixed equivariant kernel \(0\le K\le1\). They are smooth with fixed finite output support on each finite input simplex (a common finite set of possible labels). In any direction \(\delta_x-\delta_{x'}\), derivatives vanish at zero output weights and each \(Y=A,L\) satisfies
\[
 \Big(\sum_{Y_i>0}\dot Y_i^2/Y_i\Big)^{1/2}
 \le C_d(1+d(x,x'))\epsilon^{-10}
 \begin{cases}1&r'=6r,\\ r^{10}&r'=r.\end{cases}
\]
For any finite probabilistic mixture, bars denoting means,
\[
 \overline{A^TKL}-\bar A^TK\bar L
 \ge \overline{\phi_r(P)}-\phi_{r'}(\bar P)-30\epsilon .
\]

## Why it works

Give each center weight \(\psi(E_y)^2\exp(N(E_y-\theta))\) and add a null label of weight one before normalizing and discarding it. For \(A\) use \(\theta=.80\) and a smooth nondecreasing cutoff rising from zero to one over \([.70,.75]\). For a second selector \(D\) use \(.66,[.58,.62]\). All scores above \(1/2\) have intersecting mass balls pairwise, so the active labels lie in one \(4r\)-ball of size at most \(e^{\gamma r}\). Choose \(N=(25\gamma+4)r\epsilon^{-2}\). Differentiate normalized square roots. The score derivative costs \(d(x,x')/r\), and the cutoff derivatives cost a sum bounded by a constant times \(e^{\gamma r-.04N}\). Soft selection loses at most \(3\epsilon\) against the maximum centered at .8. If \(A_y>0\), \(D\) has mass at least \(1-\epsilon\) and mean score at least \(\max E-2\epsilon\).

For the enlarged radius take \(L_z=D_z E_z,\ K_{yz}=1_{d(y,z)\le4r}\). For fixed radius truncate \(P\) around each \(z\) with \(\chi_{10r}\), putting residual mass at a null symbol. Use all length \(b=\lceil C_d r\epsilon^{-4}\rceil\) strings in the \(20r\)-ball plus null. Let \(K_{y,(z,w)}\) be their empirical score. Weight strings by \(\pi_z(w)\propto e^{-C'_d rb\epsilon^{-2} S(w)}\), where \(S\) is the log-sum-exp of the signed discrepancies from the truncated scores on the \(22r\)-ball, scaled to approximate their maximum within \(\epsilon\). Take \(L_{z,w}=D_z\pi_z(w)\). Sampling and the union bound give one accurate string, so choosing the constants sufficiently large suppresses every discrepancy above \(4\epsilon\) to total probability at most \(\epsilon\). The derivative of \(S\) is a convex average of derivatives. Fisher squares add conditionally since \(\sum_w\dot\pi_z(w)=0\).

**CHECKED.** In both versions \(KL\) is at most the enlarged or unchanged score plus \(10\epsilon\) everywhere, and at least the original score minus \(10\epsilon\) on selected labels. Center by .8, bound the first pairing below and the pairing of the means above by linearity of scores. The null masses cancel in the centered difference.

## Limits

The fixed-radius string construction is expensive. Metric growth enters \(C_d\). This gives a lower bound on loss of concentration measured by the pairing, with no coercivity when concentration is already low. I did not check the full connection built in §5.

## Tried on

- **Yang–Mills (2026-12-28), open as a diagnostic.** Try a finite set of gauge-invariant coarse holonomy tests. First require a metric entropy bound independent of mesh and a nonabelian lower bound on actual loss per scale. A refining word metric with growing generating set or identical abelian loss kills this application. The group hypothesis does not include continuous SU(2) with its usual distance.
