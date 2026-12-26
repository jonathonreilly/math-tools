---
name: Fourth-root splitting of Ward channels
does: Split one damping update into active and reserve parts while preserving the squared kernel and an exact inverse energy.
use_when: A recursion transports a complex entrywise square, a positive Dirichlet form and fourth-power row bounds together.
kind: multiscale
field: Resolvents and electrical networks
status: proved
checked: Derived the dual variance formula and reserve scaling for arbitrary positive splitting weights (Codex, by hand)
source: OpenAI 261 [§4, port identities and reserve target](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Absolutely-Continuous-Spectrum-for-Weak-Disorder-Anderson-Models-in-Dimensions-at-Least-Three-September-23-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED for two copies. CHECKED finite extension. Let $M$ be real symmetric, $t>0,\ g=(M-it\operatorname{diag}p)^{-1}$, $p_i>0,\ {\rm Im}\,g_{ii}=p_i$. Put $h=\sqrt t\,g,\ K_{ij}=h_{ij}^2$, and
$D(f)=\frac12\sum_{ij}p_ip_j|h_{ij}|^2|f_i-f_j|^2$.
Assume only constants have zero energy and let $X(y)=y^*D^+y$ for neutral charges $\sum y_i=0$, using the matrix of the form. Split site $i$ into a finite family of channels $x$ with $w_x>0,\ \sum_{x\mapsto i} w_x=1$. Set
$h'_{xz}=(w_xw_z)^{1/4}h_{ij}$ for $x\mapsto i,z\mapsto j$, $p'_x=\sqrt{w_x}p_i$, and define $K',D',X'$ likewise. Then $\|K'\|=\|K\|$, $\sum_z|h'_{xz}|^4=w_x\sum_j|h_{ij}|^4$, and for $Y_i=\sum_{x\mapsto i}y_x$,
$$
 X'(y)=X(Y)+\sum_i p_i^{-2}
 \left(\sum_{x\mapsto i}|y_x|^2/w_x-|Y_i|^2\right).
$$

## Why it works

CHECKED. The duplication matrix with entries $\sqrt{w_x}1_{x\mapsto i}$ is an isometry intertwining the squared matrices. Ward gives $\sum_j p_j|h_{ij}|^2=p_i$. Thus the lifted energy equals the old energy of the weighted site means plus the within-site variances times $p_i^2$. Maximize $2\Re\langle y,f\rangle-D'(f)$ separately on means and zero-mean fluctuations for the dual identity. On one reserve of weight $\theta\in(0,1)$ per site, carrying all the charge, $\theta X'= \theta X+(1-\theta)\sum_i|Y_i|^2/p_i^2$. The reserve-only fourth-power row sum scales by $\theta^2$.

## Limits

ARGUED. The lifted matrix is a scaled duplication, generally singular. Treating it as a new resolvent would be wrong. A diagonal mismatch changes the variance coefficient. I did not check all corrections accumulated while deleting active channels.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, open as bookkeeping. Test a blocked positive boundary kernel for the exact weighted row identity after physical normalization. If restoring it needs a cutoff-dependent diagonal change, the reserve margin may disappear. No source of a nonabelian gap is supplied.
