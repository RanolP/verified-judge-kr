/-
농도 증명 규칙(`Proves`)의 경계 시험. 판례가 갈린 양쪽이 규칙에서도 갈리는지 본다.
`lake env lean docs/dui44/repro/bac_evidence.lean`. 오류 없이 끝나야 한다.
-/
import VerifiedJudgeKr.Crim.DrunkDriving.Rules

open VJK.Crim.DrunkDriving

macro "ev" : tactic =>
  `(tactic| simp [World.base, BacAtLeast, Proves, LateShort, RetroShort, Enough])

-- 역추산: 초과분이 10분의 감소치에 못 미치면(2002도6762, 2005도3904) 부족하고, 넘으면(2004도8387, 약 43분) 충분하다
example : ¬ BacAtLeast { World.base with bac := some (.retro 7), sinceDrive := some 325 } 50 := by ev
example : ¬ BacAtLeast { World.base with bac := some (.retro 47), sinceDrive := some 30 } 50 := by ev
example : BacAtLeast { World.base with bac := some (.retro 46), sinceDrive := some 43 } 50 := by ev
-- 상승기: 근소한 초과는 다른 사정을 종합해도 부족하고(2013도6285 앞부분), 크게 넘으면 종합 판단에 달려 있다(2013도8649)
example : ¬ BacAtLeast { World.base with bac := some (.later 201), sinceDrink := some 23, sinceDrive := some 35, bacEnough := fun _ => True } 200 := by ev
example : BacAtLeast { World.base with bac := some (.later 255), sinceDrink := some 25, sinceDrive := some 59, bacEnough := fun s => s = 200 } 200 := by ev
example : ¬ BacAtLeast { World.base with bac := some (.later 255), sinceDrink := some 25, sinceDrive := some 59 } 200 := by ev
-- 지체 없이 잰 수치: 특별한 사정이 없으면 운전 당시의 농도다(2018도6477)
example : BacAtLeast { World.base with bac := some (.later 59), sinceDrive := some 10 } 50 := by ev
example : ¬ BacAtLeast { World.base with bac := some (.later 59), sinceDrive := some 10, bacDoubt := True } 50 := by ev
-- 입을 헹구지 않은 수치: 기준치 이하면 부족하고, 넘으면 규칙만으로는 정하지 않는다(종합 판단)
example : ¬ BacAtLeast { World.base with bac := some (.unrinsed 50), bacEnough := fun _ => True } 50 := by ev
example : BacAtLeast { World.base with bac := some (.unrinsed 58), bacEnough := fun s => s = 50 } 50 := by ev
