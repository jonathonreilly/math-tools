---
name: Signed tail differences controlled by a neighboring atom
does: Propagate positive slopes of cumulative additive functionals without stochastic monotonicity of the chain.
use_when: A transition ratio splits into a geometric factor and a slowly varying factor, and individual lag signs are inaccessible.
kind: comparison
field: Self-avoiding walks
status: proved
checked: Codex rederived the telescoping comparison and slope induction and repaired the summability justification on p. 7.
source: https://arxiv.org/pdf/2612.36170v1 pp. 3–9, Lemma 2.1, equations (2.6)–(2.14) and Proposition 1.5
found: 2026-12-28
---

## Statement

PROVED · For $i,j\ge1$, $t=i+j-1$, let
$$Q_{ij}=2^{-t}\binom{t-1}{i-1}e^{-gt^2-\nu t},\quad q=e^{-2g},\quad K_{ij}=Q_{ij}h_j/(Qh)_i.$$
Take $g>0$, $\nu$ at the paper's critical value $\|Q\|=1$, and strictly positive log-concave $h\in\ell^2$. CHECKED · The comparison works for any real $\nu$. With $U_i(j)=\sum_{\ell>j}K_{i\ell}$, for $j\ge0$,
$$-(1-q^j)K_{i,j+1}\le U_{i+1}(j)-U_i(j)\le\frac{1-q^j}{q^{-i}-1}K_{i,j+1}.$$
Consequently $f_0(i)=i$, $f_{n+1}(i)=2i-1+(Kf_n)(i)$ satisfy
$$0<\delta=\min(1,2\inf_i K_{i1})\le f_n(i+1)-f_n(i)\le 2/(1-q^i).$$

## Why it works

CHECKED · Add $\theta(1-q^j)K_{i,j+1}$ to the tail difference to form $E(j)$. Put $Z=K_{i+1,1}/(iK_{i1})$. Row ratios give $K_{i+1,j}/K_{ij}=Z(i+j-1)q^{j-1}$. Hence $Z(E(j)-E(j-1))/K_{i+1,j}=D(j)-Z$ with
$$D(j)=\frac{1-\theta(1-q^{j-1})}{(i+j-1)q^{j-1}}
+\theta\frac{1-q^j}{2j}q^i e^{-g-\nu}\frac{h_{j+1}}{h_j}.$$
Its weighted mean is $Z$ by telescoping. At $\theta=1$ both terms decrease. At $\theta=-1/(q^{-i}-1)$ the first is $(q^{-(i+j-1)}-1)/[(q^{-i}-1)(i+j-1)]$ and both increase. The centered lower partial sums have the desired signs.

Summation by parts gives $\Delta f_{n+1}=2+\sum_j(U_{i+1}-U_i)(j)\Delta f_n(j)$. The upper slope envelope cancels $1-q^j$ in both bounds, leaving lower bound $2K_{i1}$ and upper bound $2+2/(q^{-i}-1)$. Consecutive column ratios tend uniformly to zero as $i\to\infty$ by the Gaussian penalty and decreasing $h_{j+1}/h_j$, so $K_{i1}\to1$.

## Limits

CHECKED correction · The paper calls $D$ bounded on p. 7. For the negative choice it grows exponentially. Nevertheless $\sum K_{i+1,j}|D(j)|<\infty$ because $\Delta E$ is a sum of differences of summable rows and a bounded multiple of a shifted row. This suffices for the interchange. PROVED by the paper separately that the Perron vector is log-concave. I did not recheck the cited speed representation. The slope floor need not be uniform as $g$ varies.

## Tried on

- ARGUED · Yang–Mills (2026-12-28) — Open as a response test. Order an SU(2) radial observable and keep an endpoint correction when summing slab responses. First compare two boundary configurations with identical radial data but different relative color orientation. A different next radial law kills a scalar Markov closure. Even valid slope control must be uniform and give a signed pressure difference.
