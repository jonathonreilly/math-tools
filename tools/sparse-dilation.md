---
name: Bernoulli dilation of a low-degree sparse test
does: Bound an average of a low-degree function using its values on sparse inputs and the distance over which all inclusion probabilities can be increased.
use_when: Many inputs are marked rarely and the response is uniformly small whenever too few marks are present.
kind: bound
field: Approximation theory
status: proved
checked: Codex checked the coefficient estimate and obtained a sharper singleton bound by differentiating at zero
source: Note 000082 [Lemmas 7.2–7.3 and Proposition 7.1, steps 2–3, pp. 15–17](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000082-key-agreement-vs-small-memory/key-agreement-vs-small-memory.pdf)
found: 2026-12-22
---

## Statement

**PROVED** in a weighted application. Let $P$ be a real multilinear polynomial of degree at most $D$ on a finite Boolean cube, $|P|\le1$ at every vertex and $|P|\le\epsilon$ at weights $<r$, $r\ge1$ integral. For independent bits with probabilities $a_i\le1/M$, $M\ge1$, put $L=\sum_i a_i$. Then
$$|\mathbb E P|\le\epsilon\sum_{j=0}^{r-1}\frac{(2L)^j}{j!}+\frac{(4D^2/M)^r}{(2r)!}.$$
The last term can be dropped for $r>D$. A uniform approximation of an observable by $P$ within $\delta$ adds $\delta$ at the end, and costs another $\delta$ in $\epsilon$ if only the observable has the sparse bound.

## Why it works

Dilate the probabilities to $\lambda a_i$. The expectation is $p(\lambda)=P(\lambda a)$ bounded by one on $[0,M]$. Inclusion-exclusion on a $j$-cube bounds every degree-$j$ coefficient of $P$ by $2^j\epsilon$ for $j<r$. The sum of products of $j$ distinct $a_i$ is at most $L^j/j!$. Apply the **CITED** [higher Markov inequality](https://en.wikipedia.org/wiki/Markov_brothers%27_inequality#The_statement) on $[0,M]$, $\|p^{(r)}\|_\infty\le (2/M)^rD^{2r}/(2r-1)!!$, and Taylor at zero.

**CHECKED, sharper singleton case.** Suppose there are $r$ groups of $M$ bits each with $M$ integral, and $P$ vanishes if any group is empty. Then
$$|\mathbb E_{\text{one uniform bit per group}}P|\le(4D^2/M)^r/(2r)!.$$
Use $a_i=1/M$. The desired expectation is exactly $[\lambda^r]p$, since only sets with one in each group can contribute at order $r$ in the probability expansion. Apply the derivative bound at zero. The note instead conditions on the event of singleton groups at rate one, paying an extra exponential factor. The coefficient argument also handles signed values.

## Limits

The long interval depends on the **largest** probability. The small residual may be multiplied by as much as $\exp(2L)$. Boundedness only in expectation at rate one is insufficient. No verification of the rest of the source induction or formalization.

## Tried on

- **Yang–Mills (2026-12-22) — ARGUED, open for gauge-averaged masks.** Group link choices along several cuts and use gauge cancellation to require one mark per group. Check first whether averaging kills the response when any group is empty, and whether a bounded polynomial of degree $D\ll r\sqrt M$ represents the *full* response with a small uniform error. Generic partition-function ratios are rational in the weights. A formal numerator truncation is insufficient.
