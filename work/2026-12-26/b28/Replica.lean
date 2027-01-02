import Init
namespace Replica

-- For independent centered copies the mixed covariance times eight is m4 - 3 v^2.
-- a,b,c,d are the raw limiting moments scaled by 2,4,8,16.
def centeredFourth16 (a b c d : Int) := d - 4*a*c + 6*a*a*b - 3*a^4
def variance4 (a b : Int) := b - a*a
theorem gamma_excess : centeredFourth16 3 15 105 945 - 3 * (variance4 3 15)^2 = 16 * 9 := by
  decide
#print axioms gamma_excess
end Replica
