---
name: Threshold decay from conditioning on a tested set
does: Convert a bound on the mean after a few prescribed successes into an exponential upper tail, allowing dependence within the trial.
use_when: Conditioning has a cost in log probability plus a fixed amount per tested coordinate.
kind: concentration
field: Probability and quantum information
status: proved
checked: Codex checked the weighted selection, the constants and the extension to short lengths by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Threshold-parallel-repetition-for-finite-dimensional-entangled-games-September-25-2026/paper.pdf §§2.1–2.3 and §5.1, sampling and the fixed-law rate
found: 2026-12-22
---

## Statement

**PROVED** for repeated games. **CHECKED** probabilistic version. For each length \(k\) allow a class of joint laws on \(I_1,\ldots,I_k\in\{0,1\}\), closed under taking independent copies of any one law and concatenating. Let \(W=\sum I_i,\ E_C=\{I_i=1,\ i\in C\},\ p_C=\Pr(E_C)\). Fix \(0\le v<1,\ 0<\delta<1-v,\ d\ge1,\ 0<T\le\delta/4\). Require for every law and proper \(C\) of positive probability
\[
 \tau_C=\frac{\log(1/p_C)+|C|\log d}{k-|C|}\le T
 \ \Longrightarrow\
 \frac{\mathbb E[W-|C|\mid E_C]}{k-|C|}\le v+\delta/4 .
\]
Then \(\Pr(W\ge\lceil(v+\delta)k\rceil)\le\exp[-k\delta T/(16(1+\log d))]\). Natural logs. Without closure the same proof gives the bound for all sufficiently large lengths if the hypothesis is uniform there.

## Why it works

**CHECKED.** Write \(q=v+\delta,\ q_0=v+\delta/2,\ \epsilon=\delta/16,\ r=\log(q/q_0)\). If the tail has mass \(p>0\), sample \(\ell=\lceil\log(4/(\epsilon p))/r\rceil\) independent uniform indices with replacement and let \(C\) be their distinct set. The draw averages of \(p_C\) and \(\Pr(E_C,W<q_0 k)\) are at least \(A=pq^\ell\) and at most \(q_0^\ell\le\epsilon A/4\), respectively, by conditioning on the outcomes. Draws with \(p_C<A/2\) lose at most \(A/2\) in mass. Draws with conditional bad fraction above \(\epsilon\) lose at most \(A/4\). Some fixed set passes both tests.

If \(p\ge e^{-ck}\) at the claimed rate \(c\), then \(\ell\le ck/r+O(1)\). Since \(r\ge\delta/(2q)\) and \(q\log(1/q)\le1/e\), \(c/r\le\epsilon/2\) and \(c(1+\log(d/q)/r)\le3T/16\). Eventually \(|C|\le\epsilon k,\ \tau_C<T\), but the remaining mean is at least \(q_0-\epsilon=v+7\delta/16\). For short lengths, \(N\) successful blocks imply \(N\lceil qk\rceil\ge\lceil qNk\rceil\). Take \(N\)-th roots.

## Limits

**CITED** by the paper, Song's fourth-root conditioning estimate gives the fifth power in \(\delta\). I did not verify that external lemma. **PROVED** in §5, a fixed-law square-root estimate gives the cubic power. Neither follows from an unconditional mean bound. Perfectly correlated indicators show why a tested-set premise matters.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open as a rare-event test.** Use tests for bad coarse cells with a uniform conditional bound in a common torus. A single inexpensive conditioning event producing a macroscopic bad phase kills the premise. Tensoring tori need not preserve the class. No trace conversion is supplied.
- **ARGUED · Strong parallel repetition (2026-12-22), open for sharper exponents.** Test a linear conditioning budget at the desired gap. This would give a quadratic threshold rate.
