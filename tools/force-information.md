---
name: Mutual information from predicted forces
does: Bounds a thermal purity deficit using a single conditional prediction gain, integrated only to a finite heat time.
use_when: Opposite cuts have a transfer-square density and conditional expectations are easier under the original law than under a geometric mean.
kind: comparison
field: Information theory and lattice gauge theory
status: proved
checked: CHECKED Jensen, the first heat derivative, the cut multiplicity and the two-sign test and asymptotic sharpness for positive symmetric kernels. No weak-coupling estimate.
source: https://github.com/DrEli7/yang-mills-lattice-notes/blob/a7fa11f2f02fb08e585f96cc972856a74cfb30cb/papers/heatinfo.pdf · Theorems 3.1 and 5.2 with the sufficient comparison derived here. https://arxiv.org/pdf/2612.45508#page=2 · pp. 1–2 for the finite geometries.
found: 2027-01-01
---

## Statement

**PROVED.** For the four-dimensional periodic Wilson law of a nontrivial compact connected Lie group, faithful unitary representation of dimension $d$, $\beta\ge0$, set $W=(\beta/d)\sum\operatorname{ReTr}U_p$. Use even time $n\ge4$ and spatial cube side $L\ge5$. Let $X,Y$ be opposite cuts and $X_s,Y_t$ their independent heat observations, generator the sum of link Laplacians for a bi-invariant metric. Set $F^Y_e=\nabla^Y_e W$ in a fixed invariant frame and similarly for $X$. For mutual information $I(s,t)$ in nats,
$$
 I(0,0)=2\int_0^\infty\int_0^\infty\sum_{e,f}E\|\operatorname{Cov}(F^X_e,F^Y_f\mid X_s,Y_t)\|_{\rm F}^2\,ds\,dt .
$$
For the one-link heat density $h_u$, take $r=\|h_u-1\|_2^2$ with $36r<1$ and $H(u)=3r^4+(36r)^5/(1-36r)$. The paper gives $I(0,u)\le L^3H(u)$.

**CHECKED.** At any representative bond put $v(t)=E|E[F^Y_e\mid X,Y_t]-E[F^Y_e\mid Y_t]|^2$. Then
$$
 2\log Z(n)-\log Z(2n)\le 2 I(0,0)
 \le 6L^3\int_0^u v(t)\,dt+2L^3H(u).
$$

## Why it works

**CHECKED.** For the joint density $p$ the integral operator with kernel $\sqrt p$ has norm at least its pairing with the two square-root marginals. Jensen bounds this pairing below by $e^{-I(0,0)/2}$. The sum of fourth powers of singular values is $Z(2n)/Z(n)^2$ by the four-kernel cycle. Under heat, the negative derivative of mutual information on the second side is the joint Fisher integral minus the marginal one. The marginal score is the conditional projection of the joint score. Commuting invariant differentiation with heat identifies the joint second-side score with the first predictor. There are $3L^3$ bonds.

**PROVED.** For the two-noise identity differentiate the Fisher integral on the other side. For joint density $p$ and one first-side derivative $q$ both evolving by second-side heat, integration by parts gives $\partial_t\int q^2/p=-2\int p|\nabla_y(q/p)|^2$. Mixed action derivatives vanish between cuts, leaving conditional force covariances. Both infinite-noise boundaries have zero information.

## Limits

**CHECKED.** The second predictor may be replaced by any square-integrable function of $Y_t$ for an upper bound. The first must be exact or its approximation error controlled. The sufficient bound can lose even on two fair signs. At correlation $1/3$ twice their information exceeds $\log(16/15)$ although the sum of fourth powers is $17/18$.

**CHECKED · Can positivity improve the factor two?** No, even at a fixed small target, if the only extra input is positivity of the symmetric square-root kernel as an operator. **CITED.** [Swartz, pp. 1–2](https://arxiv.org/pdf/2612.45508#page=2) recalls generalized quadrangles of order $(q,q^2)$ for prime powers $q$. His new nonexistence result concerns the different order $(q,q^2-q)$ for $q\ge3$.

**CHECKED.** In the point graph, two points are adjacent if collinear. A point has $d=q(q^2+1)$ neighbors. Adjacent points have $q-1$ common neighbors and nonadjacent ones have $q^2+1$, by uniqueness of the projection onto each line. Counting paths of length two to nonneighbors gives $d(d-q)/(q^2+1)=q^4$ such points. Let $v=1+d+q^4$. The adjacency matrix $B$ therefore satisfies $(B-(q-1)I)(B+(q^2+1)I)=0$ on the complement of the constants. Put
$$
 K=\mathbf{1}\mathbf{1}^{T}-B+(q-1)I,\qquad
 p_{ij}=K_{ij}^{\,2}/(vR),\qquad R=q^4+q^2 .
$$
Then $K\succeq0$. Each row has one $q$, $d$ zeros and $q^4$ ones. Both marginals are uniform. The information and the squared top singular value of the entrywise square root of $p$ are
$$
 I(X;Y)=\log(v/R)+2q^2\log(q)/R=1/q+O(q^{-2}\log q),\qquad
 s_1^2=(q^4+q)^2/(vR)=1-1/q+O(q^{-2}).
$$
Since $s_1^4\le S\le s_1^4+(1-s_1^2)^2$, we have $-\log S=2/q+O(q^{-2})$. Add an arbitrarily small multiple of $\mathbf{1}\mathbf{1}^T+I$ to $K$ and renormalize if strict positivity is wanted. By continuity the errors can be made smaller than $q^{-3}$. For any fixed $b>0$, take $\lfloor bq/2\rfloor$ independent copies. The two costs add under products, giving $-\log S\to b$ and information tending to $b/2$. This example does not produce a local transfer with nonnegative kernels at all intermediate times. A gain from that structure is still possible.

## Tried on

- Yang–Mills mass gap (2027-01-01) · **ARGUED · Open.** Put $n=D,L=2D$. First use coarse pairs of cut observables to lower-bound the information. A lower bound above half the target kills this approach for that box. If it survives, the missing estimate is $\int v$ of order $D^{-3}$ with the displayed coefficient after reserving the tail. No uniform bound follows from the identity.
