---
name: Retaining local variance by resampling opposite stars
does: Restrict a pair-seeded product space so local conditional averages retain extensive variance despite conflicting endpoint information.
use_when: One shared random seed gives two different observations and a simultaneous resampling preserving the far ends costs little.
kind: local-to-global
field: Probability and approximation hardness
status: proved
checked: CHECKED by Codex by comparing projection ranges and counting the two sampling probabilities. Hardness parameters not replayed.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Factor-Two-Hardness-Threshold-for-Vertex-Cover-September-23-2026/paper.pdf §5, own-question variance. Gradient application in §6.
found: 2026-12-26
---

## Statement

PROVED · Take \(d\ge4,\ r,M\ge1\) integers. Independently draw \(s_j\) uniform on \([-1,1]^r\) at each vertex and \(c_e\) uniform on \([M]\) at each edge of the complete graph. Endpoint \(j\) sees a finite-valued \(Q_{e,j}(c_e)\), with no independence required between the two endpoints. Suppose real bounded Borel \(f\) has mean zero over all weights \(s\) at every fixed seed vector, and \(\mathbb E f^2\ge\nu d,\ \nu>0\). Its oscillation is at most 2 on one weight, 4 on one seed, and 2 on changing **all** seeds incident to any \(k\) while preserving every other endpoint's observation, with unmentioned variables fixed.

For \(2\le h\le d\) integral and \(16h+32h^2\le\nu d/2\), one can freeze weights outside some \(h\)-set \(J\) and seeds outside its induced edges, leaving the other variables independent with original laws. Let \(u_j\) be the observations at \(j\) on internal edges, \(H_j=\mathbb E[f\mid u_j,s_j]\) under this remaining law. Then
\[
 \sum_{j\in J}\mathbb E_{u_j}\operatorname{Var}_{s_j} H_j\ge \nu h/4.
\]

## Why it works

PROVED · Decompose orthogonally by nonempty weight support \(S\). Designate one \(j\in S\) per support. Only on its incident edges split into constant, centered observation at \(j\), and residual. Elsewhere use constant and centered. Denote nonconstant edges by \(T\) and residual neighbors by \(N\). Energies weighted by \(|S|, |T|\) sum to at most \(4d,8d^2\) respectively by resampling.

CHECKED · Let \(D_k\) average the whole star at \(k\) keeping opposite observations fixed. Its range is contained in that of the single-edge average keeping \(j\)'s observation. Thus residual energy charged at \(k\) for a given \(S\) is at most \(\|(I-D_k)f_S\|^2\). Sum first over orthogonal weight supports, since \(D_k\) preserves them, then over \(k\). This bounds the \(|N|\) cost by \(4d\) without commuting opposite projections on an edge.

For uniform \(J\), require \(j\in J\), exclude \(S\setminus\{j\}\) and \(N\) from it, and forbid internal edges of \(T\) away from \(j\). The surviving energy counts after averaging frozen data. Given inclusion, other vertices enter with probability \(p_1=(h-1)/(d-1)\) and pairs with \(p_2=p_1(h-2)/(d-2)\). Hence the expected sum is at least \((h/d)(\nu d-8dp_1-8d^2p_2)\ge\nu h/2\). This leaves positive probability for the stated conclusion.

## Limits

The restricted law is a product only before conditioning on any decoder outcome. Total variance alone allows a pure seed term. A bound on changing each seed separately loses a factor of order \(d\) on the star cost.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, open as a test of locality. For an auxiliary product representation of a seam response, compute \(\sum_k\|(I-D_k)f\|^2/\|f\|^2\) before selecting local witnesses. Reject if this diverges with the cutoff or the response has only a seed term. Wilson links under the interacting law are not independent. A lower bound on local variance still needs a contradiction from the Wilson dynamics.
