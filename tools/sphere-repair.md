---
name: Exact feasibility by enlarging the active row set
does: A small squared hinge loss and a reserve of free dimensions give an exactly feasible unit vector.
use_when: Minimum-norm correction can damage constraints that were initially slack.
kind: construction
field: Spherical perceptron feasibility
status: proved
checked: CHECKED by Codex — checked that even the pending row batch fits the dimension budget and that the norm restoration preserves feasibility. Random row estimates not rederived.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Microscopic-jamming-in-the-negative-spherical-perceptron-September-24-2026/build/main.tex#L3876-L3900 §6, row hypotheses | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Microscopic-jamming-in-the-negative-spherical-perceptron-September-24-2026/build/main.tex#L3957-L4089 §6, slab direction and deterministic repair
found: 2026-12-22
---

## Statement

**PROVED.** Let \(A\in\mathbb R^{M\times N}\), \(0<\rho<1/8,\ K,c,u_0>0,\ d\ge0,\ \rho N\ge2\). Assume \(\|A\|_{2\to2}\le K\sqrt N\) and \(\|A_I^Tv\|\ge c\sqrt N\|v\|\) for every nonempty row set of size \(\le(1-\rho)N\) and every \(v\). Suppose \(\|y\|=1\), \(h=1+Ay\), \(\|(-h)_+\|\le d\sqrt N\), \(S=\{i:h_i\le u_0\}\) has size \(\le(1-2\rho)N\), and
\[
 d/c\le1/2,\quad L=16K^2d^2/(c^2u_0^2)\le\rho/4,\quad
 K\sqrt{4d/(c\rho)}\le u_0/2.
\]
Then some unit \(\widehat y\) has \(1+A\widehat y\ge0\).

## Why it works

**CHECKED.** Start \(T=S\). Find the minimum norm \(z\) with \(A_Sz=(-h_S)_+\), \(A_{T\setminus S}z=0\). It costs at most \(d/c\). Add every outside row \(J\) with \(|A_jz|>u_0/4\), imposing zero correction there. On solving again the increment is orthogonal to \(z\) and costs squared norm at least \(|J|u_0^2/(16K^2N)\). Completed additions thus total at most \(LN\). The pending batch separately has at most \(LN\) rows by the operator norm, so its solve is legitimate. Iterate until empty.

Now \(y'=y+z\) is feasible. If its length is at least one shrink it. Otherwise \(W=\ker A_T\cap(y')^\perp\) has dimension \(D\ge\rho N/2\). For \(B=A_{T^c}|_W\) take a unit kernel vector or normalize a longest point of \(\{\|Bw\|_\infty\le1\}\). At least \(D\) inequalities are active in the injective case, since otherwise one can perturb in both directions. Thus \(\|Bv\|_\infty\le\|B\|/\sqrt D\). Add \(\sqrt{1-\|y'\|^2}v\). This spends at most \(u_0/2\) of the remaining \(3u_0/4\) slack.

## Limits

**PROVED.** In the random application deletion of a fraction of rows first creates slack in the count. Small average loss alone supplies neither the row reserve nor uniform surjectivity. Shrinking uses the positive intercept.

## Tried on

- **ARGUED · SU(2) (2026-12-22), no direct use.** Linearized plaquette constraints can have dependent rows from closed surfaces. Test a closed cube before assuming any uniform right inverse. Deleting constraints would also change the Wilson measure.
