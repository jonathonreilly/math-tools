---
name: Absorbing a subset recursion with reciprocal binomials
does: Makes an exponential family of child terms uniformly small relative to a sum over their unions.
use_when: Two successive subset choices yield factorial ratios and each selected label has weight at least three.
kind: bound
field: Intersection theory and combinatorics
status: proved
checked: Codex checked the Vandermonde count including repeated weights, and factorial cancellation
source: https://arxiv.org/pdf/2612.36887v1 §§2–5, (2.4), (3.1) and Lemma 5.1, pp. 4–6
found: 2026-12-28
---

## Statement

PROVED. For a labeled finite set \(P\) with integral weights \(q_i\ge3\), put \(q_I=\sum_{i\in I}q_i\). Fix integers \(Y\ge u\ge3\) and set \(X=Y+q_P\). For integers \(0\le j\le x\) and for a subfamily \(L\subseteq P\) with \(x\ge u+q_L\), put
\[
 b(x,j)=2j!(x-j)!/(x+1)!,\quad K(x,j)=b(x,j)-b(x+2,j),\quad
 B_L(x)=\sum_{S\subseteq L}b(x,u+q_S).
\]
Then for any \(0\le a_{I,t}\le1/\pi\), with integer \(t\ge0\) and \(y=X+2t\),
\[
 \sum_{\varnothing\ne I\subseteq P,\ t\ge0} a_{I,t} K(y,q_I) B_{P\setminus I}(y-q_I)
 \le \frac{2}{5\pi(Y+1)} B_P(X).
\]

## Why it works

CHECKED. For \(p=q_I,w=u+q_S,h=p+w\), the ratio \(K(y,p)b(y-p,w)/K(y,h)\) equals
\[
 \frac{2y-p+4}{2y-h+4}\frac{2}{y-p+1}\frac{p+1}{h+1}\binom hp^{-1}
 \le\frac4{Y+1}\binom hp^{-1}.
\]
Sum \(K(y,h)\) over \(t\) to get \(b(X,h)\). Group by \(V=I\cup S\), \(m=|V|\ge1\). For \(|I|=k\), Vandermonde gives \(\binom hp\ge\binom mk\binom{h-m}{p-k}\). Both lower indices in the second factor and its complement are at least two. Hence summing the reciprocals costs at most \(m/\binom{2m+3}{2}\le1/10\).

## Limits

Weights are labeled even when equal. The application also needs a lower bound on the positive forcing term to prove strict ordering. I did not rederive the BGW input or the asymptotic closest pair.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. Open as a local counting test. For a connected correction with two successive support selections, divide its coefficient by the one-step coefficient for their union. Reject if only exponential weights remain, with no inverse binomial in the split. No such uniform estimate for signed Wilson coefficients is established.
