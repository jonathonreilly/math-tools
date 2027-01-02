---
name: Calibrating conditional postselection in an assembly tree
does: Compute expected retry cost from correlated parity checks before running an expensive decoder.
use_when: Rejected subassemblies can be remade locally and earlier accepted pieces retain their conditional distribution.
kind: multiscale
field: Fault-tolerant quantum circuits
status: tested-only
checked: Codex derived the conditional Walsh formula and expectation recursion. No decoder or hardware replay.
source: https://arxiv.org/pdf/2612.35651v1 §III, Appendix B.1–3 (B1)–(B2), pp. 16–18
found: 2026-12-26
---

## Statement

PROVED cost identity. At each node independently prepare its children to acceptance. Attempt a join costing an additional expected $a$ units, test the $h$ newly visible syndrome events and accept with probability $w(h)$ equal to one below $k$, fraction $f\in[0,1]$ at $k$, zero above. On rejection repeat the entire node from fresh randomness. If $P(h)$ is conditional on child acceptance and $\alpha=\sum_{h<k}P(h)+fP(k)>0$, expected cost is
$$C=(a+\sum C_{\rm child})/\alpha.$$
At leaves $a$ is the attempt cost. Independent final pieces add. For budget $B>0$ and fixed children choose the first $k$ with cumulative mass at least $(a+\sum C_{\rm child})/B$, then interpolate $f$ at that atom. No feasible threshold exists if this ratio exceeds one.

## Why it works

CHECKED. First-step conditioning gives $C=a+\sum C_{\rm child}+(1-\alpha)C$ even if attempt cost and success correlate. To compute $P$ for binary parity syndromes $s=\bigoplus_j X_j$ of independent fault vectors, invert the Walsh transform
$$p(s)=2^{-d}\sum_{u\in\{0,1\}^d}(-1)^{u\cdot s}\prod_j\mathbb E(-1)^{u\cdot X_j}.$$
Include earlier checks among the $d$ bits. Multiply by earlier acceptance weights and normalize before summing by new Hamming weight. This explicit version follows by character orthogonality. It preserves dependencies between checks.

## Limits

ARGUED. The paper tests logical performance separately, with some observables worsening. The transform grows exponentially in available bits. Peak live memory is a separate scheduling constraint. Correlated retries or uncontrolled errors in stored pieces invalidate the simple law.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no direct use. Wilson blocks interact through their interfaces. Test a proposed retry sampler on two blocks sharing a plaquette. Ignoring the boundary-dependent normalizer changes the assembled law.
