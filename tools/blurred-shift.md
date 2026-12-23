---
name: Simulating a small shift from one noisy sign
does: Construct two positive output laws whose noisy mixture mimics a translated binomial sum to exponentially small error.
use_when: An inverse binary channel has negative tails but a bounded likelihood ratio on a common central interval.
kind: comparison
field: Probability and circuit complexity
status: proved
checked: Codex checked the adjacent mass ratio, truncation, and mixture identity by hand. The application is conditional on a separate assumption.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000097-shallow-prf-from-lpn/shallow-prf-from-lpn.pdf §3.2, Lemma 3.4, p. 5
found: 2026-12-22
---

## Statement

**PROVED** (Lemma 3.4, unconditional). Fix $0<\beta\le1$, an integer $L\ge1$, and odd $T\ge 8(L+3)/\beta^2$. Let $B$ be a sum of $T$ independent fair signs. There are laws $K_+,K_-$ on the integers in $[-T,T]$ such that for each fixed sign $v$, if $Y\in\{-1,1\}$ has mean $\beta v$, drawing from $K_Y$ yields a law within total variation $2^{-L-2}$ of $B+2v$.

## Why it works

**CHECKED**. For masses $W_\pm$ of $B\pm2$ and positive odd $z\le T$, $j=(T+z)/2$, the ratio $W_-(z)/W_+(z)$ equals
$(T-j)(T-j+1)/(j(j+1))\ge((T-z)/(T+z))^2$.
Thus on $|z|\le\beta T/2$ the absolute difference of the masses is at most $\beta$ times their sum. Reflection makes the two discarded masses equal. By **CITED** Hoeffding each is at most $2\exp(\beta-\beta^2T/8)\le 2^{-L-2}$. Condition on the central interval to obtain $W'_\pm$, then use
$$
 K_y=\tfrac12(W'_++W'_-)+\tfrac{y}{2\beta}(W'_+-W'_-).
$$
The central bound gives positivity, both distributions sum to one, and averaging over $Y$ gives $W'_v$. This last step works for any common truncation with the same likelihood-ratio bound.

## Limits

**CHECKED**. Large bias in the target tails would make the inverse signed. For $m$ successive uses, a uniform conditional TV error $\epsilon$ costs up to $m\epsilon$ by telescoping. A pointwise density comparison does not follow. The surrounding computational reduction uses an assumption separate from this lemma.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED**, untested for smoothed binary readouts of center-odd loop signs. First compare the two conditional output masses at the same retained statistic. If their normalized difference exceeds the available sign bias on a set of appreciable mass, the construction fails. It supplies no weak-coupling contraction by itself.
