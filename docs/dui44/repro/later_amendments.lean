/-
법률 제15530호(자전거 2018. 9. 28., 노면전차 2019. 3. 28.)·제18491호(2022. 4. 20.)의 경계 시험.
`lake env lean docs/dui44/repro/later_amendments.lean`. 고친 뒤에는 오류 없이 끝나야 한다.
-/
import VerifiedJudgeKr.Crim.DrunkDriving.Rules

open VJK.Crim.DrunkDriving

def onRoad (v : Vehicle) (o : Operation) (d : Option VJK.Date) : World :=
  { World.base with actDate := d, vehicle := some v, operation := some o, place := some .road, bac := some (.found 100) }

macro "dui" : tactic =>
  `(tactic| simp [onRoad, World.base, DrunkDriving, Driver, CoveredVehicle, Driving, PlaceOk, OnRoad, OverLimit,
    Std05, Std03, SinceAmended, byVersion, Unmarked, OldPenalty, Repeat])

-- 자전거: 전날, 당일
example : ¬ Driver (onRoad .bicycle .drove (some 20180927)) := by dui
example : Driver (onRoad .bicycle .drove (some 20180928)) := by dui
-- 노면전차: 전날, 당일
example : ¬ Driver (onRoad .tram .drove (some 20190327)) := by dui
example : Driver (onRoad .tram .drove (some 20190328)) := by dui
-- 자율주행시스템: 전날, 당일
example : ¬ Driver (onRoad .automobile .autonomousUse (some 20220419)) := by dui
example : Driver (onRoad .automobile .autonomousUse (some 20220420)) := by dui
-- 날짜 모름: 평가에 따라 갈린다
example : Driver { onRoad .bicycle .drove none with undatedSince := fun _ => True } := by
  dui
example : ¬ Driver { onRoad .bicycle .drove none with undatedSince := fun _ => False } := by dui
example : Driver { onRoad .tram .drove none with undatedSince := fun _ => True } := by dui
example : ¬ Driver { onRoad .tram .drove none with undatedSince := fun _ => False } := by dui
example : Driver { onRoad .automobile .autonomousUse none with undatedSince := fun _ => True } := by dui
example : ¬ Driver { onRoad .automobile .autonomousUse none with undatedSince := fun _ => False } := by dui
-- 구법 표기: 개정 전 법이면 아니고, 시행 구간에 걸친 표기면 평가에 맡긴다
example : ¬ Driver { onRoad .tram .drove none with lawBefore := some 15530, undatedSince := fun _ => True } := by dui
example : ¬ Driver { onRoad .tram .drove none with lawBefore := some 16037, undatedSince := fun _ => False } := by dui
example : Driver { onRoad .tram .drove none with lawBefore := some 16037, undatedSince := fun _ => True } := by dui
example : Driver { onRoad .tram .drove none with lawBefore := some 16652, undatedSince := fun _ => False } := by dui
-- 2009. 10. 1.까지의 벌칙 조문이 적용된 사건은 날짜를 몰라도 개정 전이다
example : ¬ Driver { onRoad .bicycle .drove none with penalty := some .art150, undatedSince := fun _ => True } := by dui
-- 자전거는 제148조의2 제1항(재범 가중)의 대상이 아니다
example : ¬ Repeat (onRoad .bicycle .drove (some 20200101)) := by dui
-- 옛 값의 결론은 그대로다
example : Driver (onRoad .automobile .drove (some 20180101)) := by dui
