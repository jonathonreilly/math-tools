---
name: Capped intersection counts on selected scales
does: Convert unconditional first and second moments into repeated survival loss with additive mixing errors.
use_when: A rare survival event is correlated with a nonnegative exterior test and only absolute mixing is known.
kind: multiscale
field: Statistical mechanics
status: proved
checked: CHECKED by Codex on the cap inequality, the constant margin and geometric iteration.
source: https://hexagonmath.org/pdf/2612.08195v1 pp. 72–76, 79–81, §§5.5–5.10, (5.28)–(5.37), (5.50)–(5.69)
found: 2026-12-26
---

## Statement

PROVED in the paper's recursion. CHECKED abstraction. Let \(E_0\supseteq\cdots\supseteq E_k\) be events. At step \(i<k\), take \(Y,Y_{\rm out}\ge0,m>0\), possibly different at each step, with \(EY\ge am,\ EY^2\le bm^2,\ E(Y-Y_{\rm out})_+\le dm\) for \(a>0,b>0,d\ge0\). Put \(W=\min(1,Y_{\rm out}/m)\). Assume
\[
 E[1_{E_i}W]\ge P(E_i)EW-\eta_i,\qquad
 P(E_{i+1}\cap\{W>0\})\le\ell_i .
\]
For \(0<c\le a^2/(b+a)-d\) one has
\[
 P(E_k)\le (1-c)^kP(E_0)+\sum_{i<k}(1-c)^{k-1-i}(\eta_i+\ell_i).
\]
The same bound holds averaged over a latent endpoint if the hypotheses hold conditionally with common \(c\), averaging errors afterwards.

## Why it works

For \(X=Y/m\), write \(X=\sqrt{\min(X,1)}\max(\sqrt X,X)\). Cauchy gives \(E\min(X,1)\ge(EX)^2/(EX+EX^2)\). Cap after deletion at cost \(d\). CHECKED. \(a=9/10,b=200\) give \(81/20090>1/250\), enough for deletion of at most \(81/20090-1/250\). Boundedness now gives \(P(E_i\setminus E_{i+1})\ge cP(E_i)-\eta_i-\ell_i\). There is no division by a rare survival probability.

In the source \(Y\) counts weighted common visits, \(m=Q_J b_J^2\) with \(Q_J\) the **measured** sum of squared two-point values on a regular block and \(b_J\) a lower response envelope. Select right endpoints where every backward interval has mean log loss at most \(\tau\). Greedily removing the rightmost bad interval bounds their number by total log loss divided by \(\tau\). Abel summation then controls earlier weighted shells relative to \(Q_J\). Explore backwards for the exterior count and charge visits made too late separately.

## Limits

A per-step error floor \(\eta+\ell\) leaves a residual of order \((\eta+\ell)/c\). Replacing actual block mass by an upper bound can lose the first moment. I did not certify the paper's path mixing or two-mark estimates.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, worth testing. For the two possible gluings of two slabs, seek a positive coupling in which unresolved pairing is the survival event. Count actual opportunities for a local switch and erase opportunities whose discovery reveals the inner pairing. First test whether the mean squared divided by the second moment stays positive at fixed physical width, after gauge averaging. A cutoff-growing number of independent sheets to union-bound, or a switch equally effective on weak abelian flux without another selective input, defeats this proposal. No such coupling has been shown.
- Four-dimensional self-avoiding walk (2026-12-26). ARGUED, open for intersection estimates. Test whether deleting interactions with an explored prefix costs less than the cap margin uniformly in length.
