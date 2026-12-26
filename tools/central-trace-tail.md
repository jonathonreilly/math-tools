---
name: Dyadic angular tails for SU(2) convolution traces
does: Characterize a finite even powered trace by joint probabilities of approaching the centre without assuming independence.
use_when: The endpoint law is invariant under separate conjugations but its angles may be strongly correlated.
kind: decay-and-gaps
field: Harmonic analysis on compact groups
status: conditional
checked: CHECKED by hand in both directions. Lean checked the fourth-power multiplicity count. No identification with a Wilson transfer operator.
source: https://arxiv.org/pdf/2612.40382v1 §§2–4 (motivation only). Original follow-up to area-trace using https://www.lpthe.jussieu.fr/~zuber/Cours/InvariancesGroupTheory-2014.pdf Appendix E.1
found: 2026-12-26
---

## Statement

**CHECKED by hand.** This is an original deduction for a model operator. No claim of literature priority. Let $B\ge1$ be a fixed integer, $G=\mathrm{SU}(2)^B$ and $\mu$ a Borel probability invariant under conjugation by **every element of the product group**. The angles may be dependent. Set $P f(x)=\int f(xg)\,d\mu(g)$ on probability Haar $L^2(G)$. Write $\sigma_i=|\Im g_i|=\sin\theta_i$ in unit quaternions. For a multi-index $j$ of nonnegative integers define
\[
p_j=\Pr(\sigma_i\le 2^{-j_i}\text{ for all }i),\qquad
R_m=\sum_{j\ge0}2^{3\sum_i j_i}p_j^m .
\]
For even $m\ge4$ the following bounds hold, allowing infinity. Put $\gamma=1-1/m$,
\[
 A_m=1+2\sum_{r\ge1}2^{-r(1-3/m)},\qquad
 C_m=16\cdot4^\gamma\sum_{r\ge-1}2^{-3\gamma r}.
\]
Then
\[
 C_m^{-mB} R_m\ \le\ \operatorname{Tr}(P^m)\ \le\ (4 A_m^m)^B R_m.
\]
If also $\Pr(\sigma_i\ge\delta)\ge p>0$ in each coordinate with $0<\delta\le1$, then for even $s\ge m$
\[
 0\le\operatorname{Tr}(P^s)-1\le(1-p\delta^2/3)^{s-m}
 \big(\operatorname{Tr}(P^m)-1\big).
\]
When $R_m<\infty$ one can choose $p=1/2$ and $\delta=2^{-l}$ for any integer $l\ge0$ with $2^{3l}\ge2^m R_m$, by using the term with index $l$ in just one coordinate.

## Why it works

**CITED.** [Zuber, Appendix E.1](https://www.lpthe.jussieu.fr/~zuber/Cours/InvariancesGroupTheory-2014.pdf#page=101) gives the matrix coefficient basis and characters. In dimension $d$ use $\chi_d(\theta)=\sin(d\theta)/\sin\theta$, continuously extended. Tensor the bases. By centrality and Schur's lemma, the scalars are $\lambda_d=\mathbb E\prod_i(\chi_{d_i}/d_i)$ with multiplicity $w_d=\prod_i d_i^2$. These are real. Pairing adjacent character phases as in [area-trace](area-trace.md) bounds any nonconstant sector by $1-p\delta^2/3$ in absolute value, using one nontrivial coordinate. This proves the last comparison.

**CHECKED, upper bound.** Use blocks $2^{j_i}\le d_i<2^{j_i+1}$. In one coordinate,
\[
|\chi_d|/d\le\min(1,(d\sigma)^{-1})
\le\mathbf1_{\sigma\le2^{-j}}+
\sum_{l=0}^{j-1}2^{1+l-j}\mathbf1_{\sigma\le2^{-l}} .
\]
Multiply the majorants before taking expectation. Put $v_l=2^{3\sum_i l_i/m}p_l$ and $t_j=(\sum_{d\text{ in block }j}w_d|\lambda_d|^m)^{1/m}$. The weight of block $j$ is at most $4^B 2^{3\sum_i j_i}$. Thus $t\le4^{B/m}a^{\otimes B}*v$ where $a_0=1$, $a_r=2\cdot2^{-r(1-3/m)}$ for $r>0$ and zero otherwise. The triangle inequality in $\ell^m$ gives the result since $\sum a_r=A_m$.

**CHECKED, lower bound.** Oscillation prevents simply reversing the character estimate. Instead set $N=2^j$ in one coordinate. For $\sin\theta\le1/N$ the distance of $\theta$ to $\{0,\pi\}$ is at most $\pi/(2N)$, whence $|\chi_N|\ge 2N/\pi\ge N/2$. Use the nonnegative majorant $16\chi_N^4/N^4$ of the indicator. Its coefficients are controlled by
\[
 \chi_N^2=\sum_{r=0}^{N-1}\chi_{2r+1},\qquad
 \chi_{2r+1}\chi_{2s+1}=\sum_{t=|r-s|}^{r+s}\chi_{2t+1}.
\]
Both follow by telescoping cosine differences after multiplication by $2\sin^2\theta$ and then extending by continuity. For fixed $r$ there are at most $2t+1$ choices of $s$ with $|r-s|\le t$. Thus the coefficient of $\chi_d$ in $\chi_N^4$ is at most $Nd$ and vanishes for $d\ge4N$.

Multiply the majorants across coordinates, integrate, and take absolute values. This gives
\[
 p_j \le 16^B 2^{-3\sum_i j_i}
 \sum_{d_i<4\cdot 2^{j_i}\ \forall i} w_d|\lambda_d|.
\]
Hölder on each block $l$ bounds its contribution inside the sum by $(4^B 2^{3\sum_i l_i})^\gamma t_l$. After rescaling, $v\le c^{\otimes B}*t$ with $c_r=16\cdot4^\gamma 2^{-3\gamma r}$ for $r\ge-1$ and zero otherwise. Extend the sequences by zero at negative indices. The same triangle inequality proves necessity. Positivity and monotone limits justify the bounds for infinite series.

## Limits

**CHECKED.** For one coordinate with $\Pr(\sigma\le x)=x^\alpha$ on $[0,1]$, $\alpha>0$, the exact threshold is $\alpha m>3$. At $m=8$, $\alpha=2/5$ works even though $\mathbb E\sigma^{-1/2}=\infty$. With two coordinates choose one common $\sigma$ of exponent $2/3$, $\theta_i=\arcsin\sigma$, and independent uniform axes. Both marginal inverse half moments are finite. Yet the diagonal terms in $R_8$ grow as $2^{(6-16/3)j}$, so the eighth power has infinite trace. A product of marginal estimates is invalid.

Separate conjugation invariance is essential to the upper bound. A fixed noncentral group element gives a unitary translation with finite angular sum and no trace-class power. The constants grow exponentially in $B$, and the upper proof requires $m>3$.

## Tried on

- **CHECKED — Wilson plaquettes (2026-12-26).** A fixed number of elementary plaquettes cannot supply a uniform trace bound by this method. On a periodic four-cube of integer side $D\ge3$, use Haar link probability, action $S=\sum_f(1-\Re U_f)$ and density proportional to $e^{-\beta S}$. Let $b(r)$ be the Haar probability of the chordal ball of radius $0<r\le1$ at identity. When all $4D^4$ links lie in this ball every plaquette has chord at most $4r$, so $S\le6D^4\cdot 8r^2$. For $F=-\log Z$, concavity ($F''=-\operatorname{Var}S$) and $F(0)=0$ give, by symmetry,
  \[
  \mathbb E(1-\Re U_f)=F'/(6D^4)\le F/(6D^4\beta)
    \le 8r^2+\frac{2}{3\beta}\log(1/b(r))=:\epsilon.
  \]
  Here $\beta>0$. Haar probability on the unit three-sphere gives $b(r)\ge(2/\pi)\int_0^r\sin^2 t\,dt\ge8r^3/(3\pi^3)$, since angle at most $r$ suffices. Set $r=\beta^{-1/2}$ for $\beta\ge1$. For a product $V$ of $K$ prescribed plaquettes or inverses, with arbitrary conjugating transports, the chord triangle inequality and Cauchy–Schwarz give $\mathbb E|V-1|^2\le2K^2\epsilon$. Thus $\Pr(|\Im V|\le2^{-l})\ge1-2K^2 4^l\epsilon$. For $K=o(\sqrt{\beta/\log\beta})$ this tends to one at each fixed $l$, uniformly in $D$. Even a single such marginal forces $R_m$ to diverge along the family for every fixed even $m\ge4$. Choosing the faces adaptively after observing the configuration is not covered.
- **ARGUED — Yang–Mills (2026-12-26).** First test whether a fixed number of physical relative coordinates admits a comparison to this convolution with a cutoff-independent cost. Check independent conjugations of the law, not just a common global rotation. If that passes, test the diagonal joint tail before bounding individual coordinates. Any family with unbounded $R_m$ fails a uniform $m$th trace estimate in this model. Taking one coordinate per lattice link would reintroduce a divergent prefactor. No Wilson comparison has been established.
