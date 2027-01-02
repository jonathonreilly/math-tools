---
name: Transferring a mixture tail through a random gap
does: Identify the stationary tail of record gains when only the combined upward tail is regularly varying.
use_when: The competing mechanisms for a large jump need not each have a tail asymptotic.
kind: decay-and-gaps
field: Probability
status: proved
checked: CHECKED by Codex by conditioning, truncating the stationary gap and applying the variance decomposition.
source: https://arxiv.org/pdf/2612.36005v1 §§2–3 and §7, pp. 5–8 and 20–22, especially (7.3)
found: 2026-12-26
---

## Statement

PROVED. At each independent step, with probability $0<p<1$ add an integer $X$ to the position, else move to the previous running maximum minus an integer $R$. Use fresh independent samples and choices. Write $G$ for maximum minus position, $D$ for the most recent gain of the maximum. The pair has a unique stationary law $\mu$. If
$$F(x)=p\,\Pr(X>x)+(1-p)\Pr(-R>x)$$
is regularly varying of index $-\alpha$ (in particular the paper's $1<\alpha<2$), then $\Pr_\mu(D>x)\sim F(x)$. For its transition $P$ and all real $h\in L^2(\mu)$,
$$\mathrm{Var}_\mu(P^kh)\le p^k\mathrm{Var}_\mu h.$$

## Why it works

CHECKED. The next pair is $((G-X)_+,(X-G)_+)$ or $(R_+,(-R)_+)$. A relocation erases all past dependence, so the stationary mixture over time since the last reset has geometric weights and a synchronous coupling proves uniqueness. For any fixed $K>0$ and $x>0$, the tail lies between $\Pr_\mu(G\le K)F(x+K)$ and $F(x)$. First take $x$ to infinity then $K$ to infinity. No relative tail weights are needed. Conditional expectation on an ordinary step contributes at most $p^2$ times the conditional variance of the next test value given an ordinary step. Total variance absorbs one factor of $p$. Iterate.

## Limits

ARGUED. The tail argument works whenever $F(x+K)/F(x)\to1$ for fixed $K$. It gives no rate. Reset probability approaching zero destroys the uniform variance bound. The cited stable-limit machinery and its hypotheses were not independently verified.

## Tried on

- **Yang–Mills (2026-12-26)** — ARGUED, failed as a uniform reset argument. On even one link the worst-case Haar minorization for a concentrated conditional law goes to zero as the coupling parameter grows. A decomposition with a fixed positive refresh probability at physical scale would require a separate proof.
