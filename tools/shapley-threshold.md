---
name: A single threshold for concave Shapley merger tests
does: Replaces all concave production tests by one binomial integral using an elasticity bound.
use_when: Identical participants merge and the coalition payoff factors into headcount and an independent set value.
kind: comparison
field: Cooperative game theory
status: proved
checked: Codex derived the moment inequalities and the sign change. Neither the sharpness family nor any reported formal proof was replayed.
source: https://doi.org/10.5281/zenodo.25649051 §§2–4, Theorems 1, 3–4, Lemmas 7–8, pp. 2–4
found: 2026-12-26
---

## Statement

**PROVED.** There are \(n\ge2\) identical workers and a disjoint finite set \(T\). A coalition of \(k\) workers and \(B\subset T\) earns \(f(k)q(B)\) (allow \(B=T\)). Assume \(q\ge0\) increasing under inclusion, with \(\sum_{i\in B}(q(B)-q(B\setminus\{i\}))\le q(B)\) for every \(B\). Let \(p(t)=\mathbb E q(B_t)\) for independent inclusion probability \(t\). Merge \(s\in[2,n]\) workers into a player contributing \(s\), and let \(r=n-s\). The new player's expected marginal in uniform random order is at least \(s\) times one original worker's for **all** nondecreasing discretely concave \(f\) with \(f(0)=0\) iff
\[
 \int_0^1 p(t)[(1-t)^r-s(1-t)^{n-1}]\,dt\ge0 .
\]
For nonzero \(q\) this requires \(s\ge r(r+1)\).

## Why it works

**CHECKED.** Differentiating independent inclusion probabilities gives \(0\le tp'\le p\) by the deletion bound. Put \(c_k(d)=\binom dk\int_0^1p(t)t^k(1-t)^{d-k}dt\). Integration by parts gives \(0\le c_{k+1}-c_k\le c_k/(k+1)\), so \(c_k/(k+1)\) decreases. Write \(a=c(r), b=c(n-1)\). Expand \((1-t)^r\) by multiplying by \((t+1-t)^{s-1}\). Bounding each \(b_k\) by \((k+1)b_0\) makes the ratio \(a_0/b_0\) at most its value for \(p=t\), namely \(n(n+1)/((r+1)(r+2))\). The test \(a_0\ge sb_0\) forces the stated size bound and \(r<s\).

Condition on the arrival time. Successive gains for \(f_m(k)=\min(k,m)\) differ by \(D_k=\sum_{j=\max(0,k-s+1)}^{\min(k,r)}a_j-s b_k\) from \(m=k\) to \(k+1\). Until \(k=r\) each step adds at least \(a_0-sb_0\), then no positive term enters. Since \(D_0\ge0\) and the total is zero by linear production, every prefix is nonnegative. The \(f_m\) generate the cone by successive slope drops. Zero \(q\) is trivial.

## Limits

**PROVED** separately in the paper, allowing any fixed factor above one on the right of the deletion bound permits counterexamples with the first threshold gaining and the second losing. The single test is for universal gain, not a criterion for one prescribed technology.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), no direct use.** A plaquette-set response supported first on a completed loop fails the deletion budget as soon as two indispensable plaquettes each erase the whole response.
