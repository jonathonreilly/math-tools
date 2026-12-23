---
name: Splitting a binary observation into independent weaker observations
does: Characterize exactly which independent biased signs can be generated from one sign by a common randomization.
use_when: Several conditionally independent replicas are needed but only one noisy observation of a binary variable is available.
kind: construction
field: Probability
status: proved
checked: Codex inverted the two-point channel and checked necessity and endpoints by hand and the three-point obstruction algebra in Lean 4.37.1
source: Note 000070 [Lemma 7.2, p. 13](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000070-pke-from-worst-case-sparse-lpn/pke-from-worst-case-sparse-lpn.pdf)
found: 2026-12-22
---

## Statement

**PROVED.** Given a bit with rational sign bias $0<\beta<1$, the note adds a random bit vector independent of that bit to produce $r\ge1$ independent bits of bias $\beta/r$. Bias means the expectation of the associated sign.

**CHECKED, sharp extension.** Let $s=\pm1$ be unknown, $\Pr(X=s\mid s)=(1+\beta)/2$, $0<\beta<1$. A single Markov kernel from $X$ to $Y\in\{\pm1\}^r$ can give, for both values of $s$, conditionally independent $Y_i$ with means $s a_i$, $0\le a_i<1$, **if and only if**
$$\sum_i\operatorname{artanh} a_i\ \le\ \operatorname{artanh}\beta.$$
The largest common bias is $\tanh(\operatorname{artanh}(\beta)/r)$. At $\beta=0$ all biases must vanish. At $\beta=1$ the input reveals $s$.

## Why it works

Let $p(z)=2^{-r}\prod_i(1+a_i z_i)$. Return $Y=XZ$ where the independent mask has mass
$$w(z)=\tfrac12(p(z)+p(-z))+\tfrac1{2\beta}(p(z)-p(-z)).$$
The two equations for the required output laws have determinant $\beta$, so every kernel must have rows $w(z),w(-z)$. Sums are one. Nonnegativity is exactly $|p(z)-p(-z)|\le\beta(p(z)+p(-z))$. The maximum log likelihood ratio is $2\sum_i\operatorname{artanh}a_i$, attained at all plus. Convexity gives $r\operatorname{artanh}(\beta/r)\le\operatorname{artanh}\beta$. The mask bits generally have to be dependent.

## Limits

**CHECKED.** For a continuous input $s\in[-1,1]$ with $\mathbb E[X\mid s]=\beta s$, any postprocessed pair moment is affine in $s$. Independence would require $a_1a_2s^2$. Comparing $s=0,\pm1$ forces worst-case TV error at least $a_1a_2/4$ since a sign expectation costs at most twice TV. No replay of the source proofs.

## Tried on

- **Yang–Mills (2026-12-22) — CHECKED, failed for a continuous mark.** Reusing one noisy sign of a normalized plaquette trace to make independent weak copies incurs the preceding nonvanishing error already at one site. **ARGUED, open for a binary label.** Two center signs can instead be observed through the exact kernel when the latent variable really is binary. First check whether the unobserved continuous variation still carries the opposite-cut correlation. This cannot alone distinguish SU(2) from U(1).
