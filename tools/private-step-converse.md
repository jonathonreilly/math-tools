---
name: A common quadratic test for random step lists
does: Lower-bound last-iterate risk using Shannon entropy even when individual lists are rare.
use_when: A worst-case instance must be chosen before a random signed polynomial is sampled.
kind: bound
field: Convex optimization
status: proved
checked: CHECKED by Codex on the suffix crossing, Jensen reduction and degree exponent.
source: https://hexagonmath.org/pdf/2612.08179v2 pp. 1–6, Theorem B (1.6), Lemma 2.1, §§2.2–2.3
found: 2026-12-26
---

## Statement

PROVED using CITED deterministic step counts. In any finite Euclidean dimension start within distance 1 of a minimizer of a convex function with 1-Lipschitz gradient. Draw a list of \(n\ge1\) real steps independently of the instance. Update \(x_{i+1}=x_i-h_i(\nabla f(x_i)+\xi_i)\), returning \(x_n\). The oracle sees history and may see the current step, with independent fresh randomness, conditional mean zero error and conditional second moment at most \(\sigma^2\), \(0\le\sigma\le n^{-1/2}\). Let \(R\) be the supremum expected objective gap over all such instances and oracles. Set \(p=\log_2(1+\sqrt2),\,r=1/p,\ L=\min(n,1+H)\) with list entropy in bits (infinite for nondiscrete laws), and \(d=\max(n^{-p},(\sigma^{2-2r}/n)^{1/(2-r)})\). Then for an absolute \(c>0\)
\[
 R\ge c\max\{n^{-p}L^{p-2},\min(d,\sigma/\sqrt L)\}.
\]

## Why it works

Take \(\epsilon\ge R>0\). An atom of mass \(\pi\) has exact-gradient gap at most \(\epsilon/\pi\). Append CITED Silver steps on \(1/\kappa\)-strongly convex instances until squared distance contracts strictly. Integrating the CITED Jeong–Hong count for this extended list gives
\(\sum\min(h_i^+,\kappa)\lesssim n\kappa^{1-r}+\kappa[1+\log^+(2\kappa\epsilon/\pi)]\) for \(\kappa>1\).

CHECKED. For \(\epsilon\le1/32,\sigma>0\), use one quadratic of curvature \(32\epsilon\), starting at 1 with independent noise \(\pm\sigma\). Where the later positive sum is at most \(S=1/(64\epsilon)\), later products are at least \(1/2\). The bias term makes total positive sum \(\le S\) have probability at most \(1/4\). The variance term bounds the expected sum of tested positive squares by \(1/(4\sigma^2)\). Thus with probability at least half the tested sum includes a crossing of \(S\) and its squares total at most \(1/\sigma^2\). Truncate at \(2/(S\sigma^2)\) and at least \(S/2\) remains. Integrate the count there when \(\epsilon\le\sigma/16\), obtaining \(1\lesssim n\epsilon^{2-r}\sigma^{-2+2r}+(\epsilon/\sigma)^2(1+H)\). Cauchy also gives \(\epsilon\ge\sigma/(64\sqrt n)\).

For the first term assume \(\epsilon\le n^{-p}\). Retain information \(\log_2(1/\pi)\le2L\) when \(L<n\). With \(\kappa=2(n/L)^p\), the count is \(O(\kappa L)\). In each residual replace all factors with steps \(\le\kappa\) by \(\lceil CL\rceil\) copies of \(1-\kappa x\). Concavity of log makes absolute values smaller on \([0,1/(2\kappa)]\). The conditional average \(Q\) has degree \(O(L)\), \(Q(0)=1\), \(xQ^2\le4\epsilon\). Bernstein applied to \(yQ(y^2/(2\kappa))\) gives the claimed order. For \(L=n\) average the original degree \(n\) polynomials.

## Limits

Exact-gradient tests are allowed even with a positive noise budget. The proof does not allow adaptive lists. I did not reprove the deterministic count or audit the recursive upper bound in §§3–6.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use. A random schedule of blocking maps would need a common scalar residual model and the deterministic count first.
