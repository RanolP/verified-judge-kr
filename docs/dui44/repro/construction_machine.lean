/-
`../pre2018_amendments.md`의 반례. 건설기계를 `Vehicle.other`로 옮기면 지금 규칙은 음주운전이 아니라고 한다.
조문으로는 유죄 요건을 갖추는 사실이다. 이 파일이 오류 없이 끝나면 결함이 남아 있다는 뜻이다.
`lake env lean docs/dui44/repro/construction_machine.lean`
-/
import VerifiedJudgeKr.Crim.DrunkDriving.Rules

open VJK.Crim.DrunkDriving

example : ¬ DrunkDriving { World.base with
    actDate := some 20150607, vehicle := some .other, operation := some .drove, place := some .road, bac := some (.found 100) } := by
  simp [World.base, DrunkDriving, Driver, CoveredVehicle]
