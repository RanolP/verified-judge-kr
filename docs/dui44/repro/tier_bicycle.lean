/-
제148조의2의 농도별 형은 자전거에 서지 않는다(자전거 음주운전은 제156조 제11호, 법률 제15530호, 2018. 9. 28. 시행).
`lake env lean docs/dui44/repro/tier_bicycle.lean`. 오류 없이 끝나야 한다.
-/
import VerifiedJudgeKr.Crim.DrunkDriving.Rules

open VJK.Crim.DrunkDriving

def onRoad (v : Vehicle) (d : VJK.Date) : World :=
  { World.base with actDate := some d, vehicle := some v, operation := some .drove, place := some .road, bac := some (.found 250) }

macro "dui" : tactic =>
  `(tactic| simp [onRoad, World.base, DrunkDriving, Driver, CoveredVehicle, Driving, PlaceOk, OnRoad, OverLimit,
    Std05, Std03, SinceAmended, byVersion, OldPenalty, Tier, TierInForce, BacAtLeast, Proves, Since2011, Era2011, VJK.Date])

-- 자전거: 음주운전은 서지만 구간은 서지 않는다
example : DrunkDriving (onRoad .bicycle 20210101) := by dui
example : ¬ Tier (onRoad .bicycle 20210101) 200 := by dui
example : ¬ Tier (onRoad .bicycle 20190101) 100 := by dui
-- 자동차, 노면전차, 원동기장치자전거는 그대로다
example : DrunkDriving (onRoad .automobile 20210101) ∧ Tier (onRoad .automobile 20210101) 200 := by dui
example : DrunkDriving (onRoad .tram 20210101) ∧ Tier (onRoad .tram 20210101) 200 := by dui
example : Tier (onRoad .moped 20190101) 100 := by dui
