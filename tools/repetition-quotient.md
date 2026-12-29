---
name: Survival of logical classes under repetition
does: Compute the logical image and relative distance of repeated words using a folded dual kernel.
use_when: A cover in characteristic two can send a nonzero class to a boundary even when word repetition is injective.
kind: algebraic
field: Quantum coding theory
status: proved
checked: CHECKED by the reader, the adjoint characterization and the two-sheet dimension identity.
source: https://arxiv.org/pdf/2612.40077 Theorems 1–2, pp. 7–8, with intertwining identities (9)–(13)
found: 2026-12-26
---

## Statement

**PROVED** In binary CSS codes write $X,Z$ for the small parity-check matrices on $n$ coordinates and $X',Z'$ for the large ones on $sn$. Assume $XZ^t=X'Z'^t=0$. Let $R$ repeat each coordinate $s$ times along its fiber, $P=R^t$. For $A=X,Z$ assume $A'Ru=0\iff Au=0$ and $R\operatorname{row}A\subset\operatorname{row}A'$ (identify words with columns). These follow for the paper's lifted permutation blocks by reducing fiber labels.

Put $D=P\ker Z'$, $C_0=D^\perp$, $C_1=\ker X$. Then $\operatorname{row}Z\subset C_0\subset C_1$. Repetition on $\ker X/\operatorname{row}Z$ has kernel $C_0/\operatorname{row}Z$ and image $L_Z\simeq C_1/C_0$. Its least nontrivial **repeated representative** has weight $s\min_{C_1\setminus C_0}\mathrm{wt}(u)$, with empty minimum infinite. For $s=2$,
\[
\dim L_Z=n-\operatorname{rank} Z'+\operatorname{rank} Z-\operatorname{rank} X.
\]
Swap $X,Z$ for $L_X$. Their dimensions sum to $2n-\operatorname{rank}X'-\operatorname{rank}Z'$.

## Why it works

**CHECKED** $Ru\in\operatorname{row}Z'$ exactly when $u\perp P\ker Z'$. Such a word has zero large syndrome, hence zero small syndrome. For two sheets, $\ker P=\operatorname{im} R$ so the kernel on $\ker Z'$ has dimension $n-\operatorname{rank} Z$. Subtract from $\dim\ker Z'$ and then subtract $\operatorname{rank}X$.

## Limits

Repeated representatives can miss lighter representatives even in the same logical class. I did not replay search or distance certificates. The two-sheet formula uses both the sheet count and characteristic.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) — As a diagnostic for a binary center-flux truncation, check whether a doubled direction kills a flux class before using it as a witness. **CHECKED** A full mod-two period sum of a twice-repeated cochain vanishes on the lifted doubled loop. This does not estimate all SU(2) sectors or their weights.
- **ARGUED** Quantum LDPC distance bounds (2026-12-26) — check nonperiodic low-weight representatives before using the repeated distance. Open for a proposed family.
