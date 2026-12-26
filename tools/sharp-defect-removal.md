---
name: Removing a defective log Sobolev term without a fixed rate loss
does: Promote a uniform defective inequality and asymptotically sharp bounded tests to the full limiting rate.
use_when: A weak limit controls bounded observables but normalized near-extremizers can develop spikes or collapse to constants.
kind: decay-and-gaps
field: Functional inequalities
status: proved
checked: CHECKED by Codex for the two truncation regimes and the implication to the Poincaré bound
source: https://arxiv.org/pdf/2612.41399 · §§6.4–6.5, Proposition 6.3 after (6.23), pp. 32–34
found: 2026-12-26
---

## Statement

**PROVED** in the paper's two Sobolev classes. **CHECKED** abstraction. On probability spaces $(X_N,\mu_N)$ let $\mathcal E_N$ be nonnegative quadratic forms on real linear domains containing constants of zero energy. Assume closure under absolute values and truncations, neither increasing energy, and
$\mathcal E_N(f\wedge a)+\mathcal E_N((f-a)_+)\le\mathcal E_N(f)$ for nonnegative $f$, $a>0$. Write $H(f)=\int f^2\log(f^2/\int f^2)$ with value zero for the zero function. For a fixed $R>0$ assume for every $0<r_0<R$:

1. $H(f)\le 2\mathcal E_N(f)/r_0+C_{r_0}\|f\|_2^2$ uniformly in $N$.
2. For each fixed $M,E_0$ the positive part of $r_0H(f)/2-\mathcal E_N(f)$ tends uniformly to zero as $N\to\infty$ on $|f|\le M,\mathcal E_N(f)\le E_0$.

Then for every $0<r<R$, eventually $rH(f)\le2\mathcal E_N(f)$ for the full domains.

## Why it works

**CHECKED.** First obtain eventual Poincaré at any rate below $R$. For a violating sequence with mean zero, unit variance and bounded energy, (1) gives uniform integrability of its squares. Clip at $\pm T$ to get $g$. Apply (2) to $1+ug$ at a strictly higher rate with error at most $u^3$ for fixed small $u$. Its entropy is $2u^2\operatorname{Var}(g)+O_T(u^3)$. Take $N$ large, $u$ small, then $T$ large.

Choose $r<r_0<R$. For a violating sequence $f\ge0$, $\|f\|_2=1$, write $h=H(f)>0$. From $2\mathcal E_N(f)<rh$ and (1), entropy and energy are bounded. Pass to convergent subsequences.

- Positive limiting entropy. Put $A=\sup\int f^2\log_+f^2<\infty$. Among $s_j=2^j L$, $0\le j<K$, choose $s$ with $s\int_{f^2>e^s}f^2\le 2A/K$, by summing the geometric levels pointwise. Set $a=2e^{s/2}$, $g=f\wedge a$, $t=(f-a)_+$. For $x>a$,
$x^2\log x^2-a^2\log a^2\le(1+\eta)(x-a)^2\log_+(x-a)^2+C_\eta x^2\log a^2$.
Split at a fixed large multiple of $a$ to see this. The last term integrates to $O_\eta(A/K)$ on the tail. For $\int t^2=c\le e^{-1}$, $x\log_+x\le x\log(x/c)-x+c$ gives $\int t^2\log_+ t^2\le H(t)$, with zero handled separately. Apply (2) to the finite list of possible $g$ and (1) to $t$. The defect costs $O(A/L)$. Thus in the limit $h\le(1+\eta)2\mathcal E/r_0$ after sending $K,L$ to infinity. Choose $(1+\eta)r<r_0$.
- Vanishing entropy. Set $v=(f-1)/\sqrt h$. Since $\Phi(x)=x^2\log x^2-x^2+1\ge(x-1)^2$ for $x\ge0$, $v$ has bounded norm and energy. By (1), $v^2$ is uniformly integrable. For fixed $a>1$ close to one, split as above. Then $\int(t+t^2)=o(h)$ and $(\int g-1)^2=o(h)$ by normalization. Taylor expansion gives $\Phi(f)\le2(1+\log a)(g-1)^2+t^2\log_+t^2+O_a(t+t^2)$. Apply Poincaré at $r_0$ to $g$ and (1) to $t$, then divide by $h$. This contradicts $(1+\log a)r<r_0$.

## Limits

Uniformity on the whole bounded class matters. Pointwise convergence for each fixed probe is insufficient. No estimate here proves (1) or (2) for another model. I did not verify all upstream mean-field approximations.

## Tried on

- **CHECKED · Yang–Mills (2026-12-26), direct entropy use fails.** On a nonatomic slice a bounded transfer Dirichlet form cannot satisfy (1). A normalized indicator on a set of probability $p$ has entropy $\log(1/p)$ but bounded energy. The transfer test gives a variance version using only control of concentrated vectors and bounded probes. It remains open on Wilson data.
