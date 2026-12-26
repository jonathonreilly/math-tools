import Std

-- In the one-coordinate estimate N = ||f||^2, q = ||Q f||^2,
-- u = ||Q U S f||^2 and a = 1 - t^2. The first parenthesis on
-- the right is the slack in the two-projection inequality for S f.
theorem compression_slack (N q u a rho : Rat) :
    (1-a*(1-rho))*N - (N-a*(q+u)) =
    a*((1-a)*q+u-(1-rho)*(N-a*q)) + rho*a^2*q := by
  grind

-- Marking the common infinity fibre only once. Here c=1-1/ell,
-- v counts visible finite zeros in total, p counts visible poles,
-- R is the total different budget, G bounds the genus, d counts
-- distinct finite anchors, and H bounds the sum of full supports.
theorem fibre_slack (c v p R G d H n : Rat) :
    2*G-2+c*H-((d+1)*c-2)*n =
    (2*G-2+2*n-R) + (R-c*((d+1)*n-v-p)) +
    c*(H-v-d*p) + c*(d-1)*p := by
  grind

theorem telescope (a b c d e : Rat) :
    16*a-e = 8*(2*a-b)+4*(2*b-c)+2*(2*c-d)+(2*d-e) := by
  grind

-- Positive denominators cleared in the three integer comparisons.
theorem box_cost : 30 * 100 < 55^2-1 := by decide
theorem trace_cost : 2*(8+4+2+1)*100 = 3000 := by decide
theorem extension_factor : 8^2 * 121^2 < 3 * 120^2 * 5^2 := by decide

#print axioms compression_slack
#print axioms fibre_slack
#print axioms telescope
#print axioms box_cost
#print axioms trace_cost
#print axioms extension_factor
