---
name: Comparing double tilts through their common heart objects
does: Reduces an inclusion for two independently perturbed cuts to a strict numerical estimate on a kernel in the intermediate slope interval.
use_when: Two changes of heart leave no single ambient abelian category for comparing images and quotients.
kind: comparison
field: Derived categories of threefolds
status: proved
checked: Codex checked the quotient used in both hearts, the strip maximum and all three signs using a rational lower bound for √5.
source: https://github.com/openai/math/blob/25d68c071b/preprints/A-Gepner-stability-condition-on-every-smooth-quintic-threefold-September-24-2026/paper.pdf §3, comparison of slope cuts through the uniform inclusion
found: 2026-12-26
---

## Statement

**PROVED.** On a smooth complex quintic threefold use the notation of [phase-grid](phase-grid.md). Tilt coherent sheaves at slope $b=\pm1/2$ to $\mathcal B_b$, shifting torsion-free objects of maximum slope $\le b$ by $[1]$ and keeping torsion and the factors of slope $>b$ in degree zero. Set $u=(5-\sqrt5)/10$, $\delta=10^{-5}$, $p_b=c-br$ and
\[
 N_b^\eta=d-bc+ur+\eta_0 r+\eta_1c,\qquad \|\eta\|_\infty<\delta.
\]
In $\mathcal B_b$ call a nonzero object high if $p_b=0$ or $N_b^\eta>0$. Tilt again, keeping $\mathcal T_b^\eta$ (every nonzero quotient high) and shifting $\mathcal F_b^\eta$ (every nonzero subobject low). Let $\mathcal U_b^\eta$ be its nonpositive aisle. For independent $\alpha,\theta$ in that parameter box,
\[
 \mathcal U_+^\alpha\subset\mathcal U_-^\theta,\qquad
 T_{\mathcal O}\mathcal U_+^\alpha\subset\mathcal U_-^\theta .
\]
Here $+$ and $-$ mean the two choices of $b$. The first tilt has discrete $p_b\ge0$ and is noetherian. In constructing the second torsion pair one takes a maximal subobject in the quotient-closed, extension-closed high part. A high subobject in the remainder would yield one in that part by repeatedly removing low quotients, which strictly lower $p_b$ of the kernel.

**CITED.** The geometric estimate used via Xu is $d/r\le f(|c/r|)$ for slope-semistable torsion-free sheaves with $|c/r|\le1$, where $f(x)=\max(-3x/25,x/2-7/25,28x/25-31/50)$ is the paper's envelope.

## Why it works

**PROVED.** Write $\mathcal M$ for sheaves with slope factors in $(-1/2,1/2]$ and $\mathcal L$ for the intersection of the first two hearts. Moving from $\mathcal B_-$ to $\mathcal B_+$ shifts $\mathcal M$. To rule out a nonzero map $\mathcal T_+^\alpha\to\mathcal F_-^\theta$, factor it between the common pieces $E_0\to G_0$ using the torsion pairs. Form its image $Q$ and kernel $K$ in $\mathcal B_-$. Divide $E_0$ by **only** the $\mathcal L$ torsion part of $K$. This is a quotient $U$ in both hearts, giving in $\mathcal B_-$
\[
 0\to S\to U\to Q\to0,\quad S\in\mathcal M,\quad
 U\in\mathcal T_+^\alpha,\quad 0\ne Q\in\mathcal F_-^\theta .
\]
Hence $d(S)\le0$. Put $s=553/1000$. The top slope of $H^{-1}(Q)$ must be below $-s$ and the positive-rank bottom slope of $H^0(U)$ above $s$ when present. Otherwise a shifted subobject or ordinary quotient violates its sign test. Indeed $\max_{[1/2,s]}(f(x)-x/2)=-13857/50000$. Thus $c(Q)\ge-sr(Q)$ and $c(U)\ge sr(U)$.

**CHECKED.** On $\mathcal L$, $2c\ge |r|$. Hence $C=c(Q)+c(U)\ge sr(S)$ and $C>0$ since otherwise $p_-(Q)=0$. Additivity yields
\[
 N_-^\theta(Q)-N_+^\alpha(U)
 \ge (1/2-u/s-3\delta)C-d(S)>0,
\]
contrary to the cuts. Using $\sqrt5>2.23606$, the margins $0.28-u-1.5\delta$, $0.27714-u-(1+s)\delta$ and $1/2-u/s-3\delta$ are all positive. No common exactness for the sequence containing $S$ is needed.

**PROVED.** Minimal positive $p_b$ gives $\mathcal O$ in the minus heart and $\mathcal O[2]$ in the plus heart after the second tilt. Serre duality kills $\operatorname{Ext}^{j}(\mathcal O,B)$ for $B\in\mathcal U_+^\alpha$, $j\ge2$. The twist triangle now stays in the minus aisle. Tensoring by $\mathcal O(1)$ first changes $\eta$ to $(\eta_0-\eta_1,\eta_1)$, hence the factor two in the initial width for [phase-grid](phase-grid.md).

## Limits

The overlap bound alone misses the sign by a small amount. One needs strict exclusion of both strips, including shifted negative-rank classes. I did not verify Xu's theorem or independently establish noetherianity.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, no use identified.** Neither an analogue of these two torsion pairs nor a signed rank estimate on their intervening objects is available for the partition functions.
