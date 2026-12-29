---
name: Eliminating persistent initial data by a short polynomial
does: Correct arbitrary starting states in a long tensor cascade with overhead polynomial in the axis count and a scalar convolution.
use_when: Many time steps share the same finite state cell and one needs a bound smaller than the total number of cell calls.
kind: construction
field: Linear systems and tensor costs
status: proved
checked: CHECKED by Codex by cancelling later-axis responses, clearing the common denominator and bounding the number of time coefficients. No full circuit audit.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Finite-tensor-savings-and-exact-Fourier-circuits-September-25-2026/main.pdf §5, triangular monotonicity, cascade estimate and invertible corners.
found: 2026-12-26
---

## Statement

PROVED · Fix an invertible complex cell \(K=\left(\begin{smallmatrix}M&C\\B&D\end{smallmatrix}\right)\), \(M\in GL_n,\ D\) of width \(r\ge1\) possibly singular. It sends \((x,w)\) to \((Mx+Cw,Bx+Dw)\). At each of \(t\) times supply fresh width \(N=n^k\) data, \(k\ge1\), and act successively on all \(k\) tensor axes with distinct persistent states for every axis and fiber. Write \(H=M+zC(I-zD)^{-1}B\), \(H_k=H^{\otimes k}\). Modulo \(z^t\) the data response is \(H_k x+Ew_0\), with initial state response \(E\). There is a scalar \(q_k\) of degree \(\le knr\), \(q_k(0)\ne0\), such that \(q_kH_k^{-1}E\) is polynomial of degree \(<knr\) and all nonzero output coefficients cost \(O_K((k+1)^3N)\) preweighted scalar linear gates, uniformly in \(t\).

## Why it works

CHECKED · Put \(a=\det(I-zD),\ R=\operatorname{adj}(I-zD),\ F=aM+zCRB,\ b=\det F,\ J=\operatorname{adj} F\). Take \(q_k=b^k\). The initial response on axis \(j\) has \(CR/a\) at that axis and \(H\) only on later axes. The later factors cancel on applying \(H_k^{-1}\). The cleared block is
\[
 a^{j-1}b^{k-j}
 \left(J^{\otimes(j-1)}\otimes JCR\otimes I_n^{\otimes(k-j)}\right).
\]
Using degrees \(r,nr,(n-1)r,r-1\) as upper bounds for \(a,b,J,R\) gives \(knr-1\). Evaluate at \(knr\) points in \(O_K(k^2N)\) gates per point and interpolate each output coordinate. No inverse at an evaluation point is needed. Subtract this polynomial response from the incoming data, then multiply those data by \(1/q_k\) modulo \(z^t\) before the cascade. The state contribution cancels. The remaining data block is multiplication by \(H_k/q_k\).

PROVED · For the hypothetical [tensor price laws](tensor-prices.md), the correction shear costs \(O_K((k+1)^3N)\) by [linear replay](linear-replay.md). The scalar convolution and its inverse each cost \(O(Nt\log(2t))\) by ordinary FFT and the three-shear factorization of \(\operatorname{diag}(G,G^{-1})\) up to signed exchange. This latter argument needs both circuits and avoids assuming the corner law.

To justify discarding a triangular off-diagonal block, take \(K_0=\left(\begin{smallmatrix}M&C\\0&D\end{smallmatrix}\right)\) with \(D\) invertible. Compute \(D^{\otimes k}\) by \(u=kr^{k-1}\) calls, each bundled with a fresh \(M\) group via \(K_0\). In final bottom variables every contamination block inserts \(CD^{-1}\) at one axis and complementary covectors on the others. For each axis the actual complementary covectors form a basis, so coordinate covectors give the same span with at most \(nr\) entries per block. Change basis on the \(u\) **whole groups** by \(V\), choosing preimages of a sparse basis followed by a kernel basis. At most \(nr^k\) nonzero blocks remain. Cancel by shears. The output data map \(V\otimes M\) recovers the entire cost \(n p(V)\) of the change. Dividing by \(u\) leaves an error \(\le n^2r^2/k\), proving triangular superadditivity in the limit.

## Limits

For fixed \(K\) triangular superadditivity on the corrected cascade gives \(p(M)\le p(K)\) as \(k\to\infty,\ t\asymp(k+1)^8\). Indeed the repeated data diagonal is a scalar multiple of \(M^{\otimes k}\) and the errors after division by \(tkn^{k-1}\) are \(O_K(\log(2t)/k+(k+1)^3/(tk))\). Permutations allow any invertible corner. These price statements are steps of a contradiction. The polynomial response identity stands independently. Constants need not be uniform for a growing local cell.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, poor fit. Boundary data might play the role of persistent state, but a transfer calculation already has a state space growing with the mesh. Check \(r\) before invoking the degree bound. No cutoff-uniform estimate follows.
