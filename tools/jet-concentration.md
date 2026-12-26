---
name: Concentrating long jets with two tensor powers
does: Forces every surviving leading weight into bounded distance of a period lattice from uniform pole bounds.
use_when: Translation controls positive cuts but a large negative residue can hide below the regular lattice.
kind: multiscale
field: Formal geometry in positive characteristic
status: proved
checked: Reader verified the choice of the smaller period, the factor two and the coefficient bound on a nonreduced divisor. The semistability input is external to this local argument.
source: §3, bounded polar parts https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Abundance-in-numerical-dimension-one-for-terminal-threefolds-in-positive-characteristic-September-24-2026/paper.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Abundance-in-numerical-dimension-one-for-terminal-threefolds-in-positive-characteristic-September-24-2026/build/sections/slopes.tex#L545-L600) | §5, leading jets https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Abundance-in-numerical-dimension-one-for-terminal-threefolds-in-positive-characteristic-September-24-2026/paper.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Abundance-in-numerical-dimension-one-for-terminal-threefolds-in-positive-characteristic-September-24-2026/build/sections/laurent.tex#L1-L97)
found: 2026-12-26
---

## Statement

PROVED · The source obtains the pole bounds from semistability. CHECKED · It suffices to assume the following. Let \(V\) be smooth integral projective over an algebraically closed field of characteristic \(p\ge5\), \(D\ne0\) effective Cartier, and \(G\) a vector bundle. For \(J=G,G^{\otimes2}\) assume \(\dim H^0(V,J(kD)/J)\) stays bounded for positive integers \(k\). Fix \(r\in\mathbb Z_{>0}\), \(1-2/p<c<1\), \(M_e=rp^e,\ s_e=\lfloor cM_e\rfloor\). Assume \(\mathcal O(M_eD)\) trivial on \(s_eD\) for all large \(e\). If a section of \(G(iD)/G((i-s_e)D)\) has nonzero image in \(G(iD)/G((i-1)D)\), then \(\operatorname{dist}(i,M_e\mathbb Z)\le A\) for one constant independent of \(e,i\) for all large \(e\).

## Why it works

CHECKED · Use a trivializing unit to center \(i\) at \(v\in[-M_e/2,M_e/2]\). The nested polar spaces stabilize, so a sequence \(v\to+\infty\) is impossible since \(s_e>v\). For \(v\to-\infty\), choose
\[
\max((1-c)/2,1/(2p))<\lambda<1/p.
\]
Choose \(j\le e\) with \(|v|/M_j\in[\lambda,p\lambda]\) and pass to a limit \(y\) there. Then \(j\to\infty\). Take \(m=1\) if \(y>1-c\), else \(m=2\). In the latter case \(2y\le2(1-c)<4/p<1\). Thus \(1-c<my<1\).

PROVED · Restrict to \(s_jD\), take tensor power \(m\), and translate by \(M_j\). The new cut \(w=M_j+mv\) tends to infinity while \(s_j-w\to\infty\). Tensor products retain width by expanding differences one factor at a time. At a component with nonzero leading term a coefficient has pole order divided by the component multiplicity greater than \(v-1\). Its pure tensor after translation has normalized order greater than \(w-m\). This gives unbounded actual poles, contradicting stabilization.

## Limits

CHECKED · A nonzero leading vector on a thickening can have vanishing tensor square in the top layer. The \(m\)-layer allowance avoids assuming otherwise. At the endpoint \(c=1-2/p\) the strict interval for \(\lambda\) closes.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. The translation must be a unit at every smaller width and survive products with controlled leading order. Coarse Wilson representations can contain lower-spin summands. There is no such period identification here.
