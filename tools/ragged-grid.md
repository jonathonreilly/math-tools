---
name: Two cyclic shifts on a ragged grid
does: Produces cyclic permutations simultaneously avoiding approximate linear relations on input and output from a large free alphabet.
use_when: The modulus is arbitrary and the incomplete last row prevents a direct product construction.
kind: construction
field: Additive combinatorics
status: proved
checked: CHECKED by Codex by deriving carry ranges, counting colors and recovering the two intermediate coordinates.
source: https://hexagonmath.org/2612.07644v1 §8.3, Lemmas 8.3–8.4, pp. 31–32
found: 2026-12-28
---

## Statement

**PROVED.** Fix a finite family of integer matrices of zero total column sum. Assume for each the zero-sum column subsets are precisely unions of its fixed blocks. Let \(L\ge1\) bound row \(\ell^1\) norms. Write \(u=\lfloor\sqrt n\rfloor\ge4,\ m=\lfloor u/2\rfloor,\ 0\le E\le u\) integral. Suppose \(S\subset[0,m)\cap\mathbb Z\) has size \(s\) and every integer solution over \(S\) of each matrix is constant on its blocks. If \(s^2\ge C_L(E+1)u\log(2u)\) for a sufficiently large constant depending only on \(L\), there is a permutation \(f\) of \(\mathbb Z/n\) such that, for each matrix \(A\), simultaneous representatives of every coordinate of \(Ax,Af(x)\) in \([-E,E]\) force \(x\) constant on its blocks.

## Why it works

**CHECKED recipe.** Write \(n=uv+\rho,\ 0\le\rho<u,\ x=a+uy,\ 0\le a<u\). Shift column \(a\) by \(g(a)\) modulo \(v+1_{a<\rho}\) to height \(Y\), then shift row \(Y\) by \(h(Y)\) modulo \(u\) to \(a'\), fixing the last partial row by \(h(v)=0\). For any test row \(c\) with \(c x=kn+w,\ |w|\le E\),
\[
ca=k\rho-ju+w,\quad cy=kv+j,\quad |k|\le L+1,\quad |j|\le2L+2 .
\]
The same holds for \(a',Y\). So \(ca\) lies in boundedly many intervals of radius \(E\), \(cY\) in boundedly many singletons. Since the shifts have magnitude less than \(m\), the wraps are \(0,\pm1\). Subtract the coordinate formulas. Possible \(cg\) lie in boundedly many singletons, \(ch\) in intervals of radius \(2E\). All counts depend only on \(L\).

For a list of \(N\) intervals of radius \(R\), color integers by residue mod \(3R+1\) and, for each center \(|d|>2R\), by the one of \(8L\) equal bins containing \(\{x/(2|d|)\}\). Blockwise equal colors force any row discrepancy in the list to vanish. Near centers use divisibility. At far centers the normalized discrepancy is within \(1/8\) of an integer by block cancellation, yet would be more than \(1/4\) away.

Cover each coordinate domain greedily by \(O(u\log(2u)/s)\) translates of \(S\) (some translate covers a fraction \(\gg s/u\) of what remains). Color by covering translate refined by the discrepancy colors for \(a,Y\) respectively. Label these colors injectively by shifts from one largest color class of \(S\) for \(cg,ch\) respectively. Available counts are \(\gg_L s,\gg_L s/(E+1)\), enough by hypothesis. Translate all row labels so \(h(v)=0\). The discrepancy colors and freeness first force equal labels within blocks, then equal \(a,Y\) after subtracting the common translates. These two coordinates uniquely recover the input.

## Limits

**CHECKED.** Use separate color budgets for the two shifts. Paying a factor \(E+1\) on both sides of the same injection squares the loss. The statement is asymptotic in the unspecified constant.

## Tried on

- **Yang–Mills (2026-12-28), ARGUED.** No use seen. Free alphabets constrain additive coincidences, not a weighted trace. For robust progression avoidance the first test is whether the available free set clears the square-size threshold.
