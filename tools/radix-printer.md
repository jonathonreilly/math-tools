---
name: Uniform algorithms from an arbitrarily slow circuit printer
does: Turn an effective sparse sequence of faster Fourier circuits into one algorithm for every length.
use_when: A constructive existence proof has no useful bound on the time to find the next improvement.
kind: computation-to-proof
field: Uniform complexity
status: proved
checked: CHECKED by Codex by the root-order and residual-radix bounds. Assumes a correct explicit printer.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-explicit-power-saving-for-the-exact-discrete-Fourier-transform-September-25-2026/main.pdf Appendix A, bounded-printer uniformization.
found: 2026-12-26
---

## Statement

PROVED · A fixed bit machine prints complete records of exact complex linear Fourier circuits at strictly increasing \(m_t\to\infty\), with \(s_t=o(m_t\log m_t)\) gates. Include explicit gates, output indices and straight-line scalar preparation with rational literals, field operations, only valid divisions and canonical roots of unity whose orders are literal binary integers. Then one deterministic algorithm computes every \(F_n\) in \(o(n\log n)\) exact field and \(O(\log(n+2))\)-bit word operations, including preparation and addresses, given a canonical root of a specified order below \(8n^3\).

## Why it works

PROVED · Normalize to at most one output bit per step. Run for \(B=\lfloor\log_2 n\rfloor\) steps, and take the last complete record with \(2\le m\le\sqrt B\), falling back to radix two. Every fixed record eventually qualifies. Precompute the selected data once in polynomial time in \(B\).

CHECKED · Let \(X=2n-1,\ H=\lfloor\log_m X\rfloor,\ p=\lceil X/m^H\rceil,\ P=m^Hp\). Then \(p\le m,\ X\le P<2X\). At length \(P\) use \(H\) radix-\(m\) layers and a direct radix-\(p\) layer, tabulating twiddles in linear work. Chirp convolution with \(2jk=j^2+k^2-(k-j)^2\) needs three transforms. Dividing the cost by \(n\log n\) leaves
\[
 O((1+p)/\log n+1/\log m+s/(m\log m))+o(1),
\]
which vanishes. Literal order lengths sum to at most \(B\), so their product \(R\le n\). A root of order \(2nPR\) covers every request.

## Limits

An abstract liminf with no printer is insufficient. Succinct loops or computed root orders need independent bounds. There is no rate of improvement, stability estimate or bit complexity bound for the field arithmetic.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. An effective sequence of isolated good box sizes cannot be substituted for the required common physical scale without a theorem extending the estimates.
