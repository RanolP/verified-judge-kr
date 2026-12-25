import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1990-07-24 선고 89누8224 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-07-24_89누8224.md` (sha256 `324380fb6013bdcf…`).
문장 대장: `docs/gift45/ledger/89누8224.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C89Nu8224

namespace I1

/-!
## 쟁점 89누8224-1 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립한다(과세 적법)
[s10] 원문: "이와 같은 취지의 원심판단은 옳고, 여기에 증여의제규정의 해석적용에 관한 법리오해나 이유모순이 잘못이 없다"

**미증명** (rule_gap): 쟁점은 원인무효인 등기에는 증여의제 규정을 적용할 수 없다는 법리(85누313)와, 스스로 자경의사를 가장해 등기한 명의자가 그 등기의 무효를 주장하는 것은 신의칙·금반언에 반한다는 판단이다. 규칙에는 원인무효 등기와 신의칙에 관한 법리가 없다(rules_notes '가져오지 않은 것'). 실질소유자가 원고와 다르다고 직접 말한 구절은 없어 ownerDiffers를 받지 않았다. s14의 '위 소외 1의 소유권취득을 위하여'를 그 판단으로 받을지는 사람이 확인할 일이다. s14의 '조세회피의 목적이 없었음을 인정할 증거가 없다'는 지금 규칙이 w.avoidance·w.giftTaxAvoidance로 받는 판단인데 아직 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawAs = none
  /-- [s8] 원문: "1987.5.20.(원심은 1987.5.19.로 오기 하였다) 농지인 위 토지들에 관하여 그 앞으로 소유권이전등기를 경료한 사실" -/
  f3 : w.regDate = some 19870520
  /-- [s8] 원문: "농지인 위 토지들에 관하여" -/
  f4 : w.asset = .land
  /-- [s8] 원문: "그 앞으로 소유권이전등기를 경료한 사실" -/
  f5 : w.record = .landRegistry
  /-- [s8] 원문: "위 소외 1과 의논한 끝에" -/
  f6 : w.consent = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Has w 3474 19820101 ∧ Target w ∧ Recorded w := by
  refine ⟨?_, ?_, ?_⟩
  · simp [Has, hf.f1, hf.f2, hf.f3]
  · simp [Target, Lacks, hf.f1, hf.f3, hf.f4]
  · simp [Recorded, hf.f5]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regDate := some 19870520
    asset := .land
    record := .landRegistry
    consent := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 89누8224-2 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립한다(과세 적법)
[s14] 원문: "조세회피의 목적이 없었음을 인정할 증거가 없다고 판단하였음은 옳고"

**미증명** (no_facts): 법원은 조세회피 목적이 없었다는 증명이 없다는 이유(증명책임)로 결론을 냈다. 지금 규칙(NoAvoidance)은 증명 부족 판단을 w.avoidance·w.giftTaxAvoidance로 받는다. 이 쟁점에는 아직 그 전제를 옮기지 않았다. 1991년 전 판이라 옮길 때 둘 다 받아야 ¬ NoAvoidance w가 나온다. Deemed w는 실질소유자가 원고와 다르다고 직접 인정·판단한 구절이 없어 증명할 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawAs = none
  /-- [s8] 원문: "1987.5.20.(원심은 1987.5.19.로 오기 하였다) 농지인 위 토지들에 관하여 그 앞으로 소유권이전등기를 경료한 사실" -/
  f3 : w.regDate = some 19870520
  /-- [s8] 원문: "농지인 위 토지들에 관하여" -/
  f4 : w.asset = .land
  /-- [s8] 원문: "그 앞으로 소유권이전등기를 경료한 사실" -/
  f5 : w.record = .landRegistry
  /-- [s8] 원문: "위 소외 1과 의논한 끝에" -/
  f6 : w.consent = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Has w 3474 19820101 ∧ Target w ∧ Recorded w := by
  refine ⟨?_, ?_, ?_⟩
  · simp [Has, hf.f1, hf.f2, hf.f3]
  · simp [Target, Lacks, hf.f1, hf.f3, hf.f4]
  · simp [Recorded, hf.f5]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regDate := some 19870520
    asset := .land
    record := .landRegistry
    consent := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.NomineeTrust.Cases.C89Nu8224
