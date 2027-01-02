-- Cross-multiplied rational comparisons only. No floating point or native_decide.
set_option maxRecDepth 2000
set_option maxHeartbeats 3000000

theorem expSeries : 2718 * 5040 < 1000 * 13700 ∧
    1000 * (13700 * 64 + 9) < 2719 * 5040 * 64 := by decide +kernel
theorem expBounds : 2719^8 < 2999 * 1000^8 ∧
    57999 * 1000^11 < 2718^11 := by decide +kernel
theorem attenuation : 8 * 1499^1500 < 3 * 1500^1500 := by decide +kernel
theorem lowerPower : 29^320 < 100000 * 28^320 := by decide +kernel
theorem upperCost : 1000 * (96 * 200^2 * 3^26) < 8^26 := by decide +kernel
theorem lowerCost : 12 * 400^2 > 19 * 100000 := by decide +kernel
theorem perturbation : 10^6 * 7 * 6 * 800^4 < 10^20 := by decide +kernel
#print axioms expSeries
#print axioms expBounds
#print axioms attenuation
#print axioms lowerPower
#print axioms upperCost
#print axioms lowerCost
#print axioms perturbation
