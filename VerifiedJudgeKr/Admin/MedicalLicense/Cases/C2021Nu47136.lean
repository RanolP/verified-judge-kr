import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 서울고등법원 2021-12-10 선고 2021누47136 (의사면허취소처분취소)

원문: precedent-kr `일반행정/하급심/서울고등법원_2021-12-10_2021누47136.md` (sha256 `f98fdd971016f488…`).
문장 대장: `docs/med66/ledger/2021누47136.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2021Nu47136

namespace I1

/-!
## 쟁점 2021누47136-1 — 검증용(사후 검증)

법원의 결론: 제재·처분의 사유(위반)가 있다
[s88] 원문: "그 형의 집행 종료 등으로 면허취소처분 이전에 결격사유가 해소되었다고 하더라도 이를 달리 볼 것은 아니다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "피고는 2020. 7. 28. 원고에 대하여" -/
  f1 : w.dispDate = some 20200728
  /-- [s13] 원문: "위 판결이 2016. 5. 12. 그대로 확정되었다" -/
  f2 : w.sentenceFinal = some 20160512
  /-- [s13] 원문: "인천지방법원에서 의료법위반죄로" -/
  f3 : w.medLawCrime = some true
  /-- [s13] 원문: "징역 6월에 집행유예 2년을 선고받았고" -/
  f4 : w.sentence = some .suspended

theorem holding (w : World) (hf : Findings w) : MustRevoke w := by
  exact mustRevoke_of_crime w hf.f1 (by decide) hf.f2 (by decide) hf.f3 (Or.inl hf.f4)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20200728
    sentenceFinal := some 20160512
    medLawCrime := some true
    sentence := some .suspended }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2021누47136-2 — 검증용(사후 검증)

법원의 결론: 재량권을 일탈·남용하지 않았다
[s102] 원문: "이 사건 처분을 한 것에 재량권을 일탈·남용한 위법이 있다고 볼 수는 없다"

**미증명** (rule_gap): 기속행위여서 재량이 없다는 데까지 증명했다. 이 쟁점의 나머지인 실효의 원칙과 관행 변경은 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "피고는 2020. 7. 28. 원고에 대하여" -/
  f1 : w.dispDate = some 20200728
  /-- [s13] 원문: "위 판결이 2016. 5. 12. 그대로 확정되었다" -/
  f2 : w.sentenceFinal = some 20160512
  /-- [s13] 원문: "인천지방법원에서 의료법위반죄로" -/
  f3 : w.medLawCrime = some true
  /-- [s13] 원문: "징역 6월에 집행유예 2년을 선고받았고" -/
  f4 : w.sentence = some .suspended

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : MustRevoke w ∧ NoDiscretion w := by
  have h : MustRevoke w := mustRevoke_of_crime w hf.f1 (by decide) hf.f2 (by decide) hf.f3 (Or.inl hf.f4)
  exact ⟨h, Or.inl h⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20200728
    sentenceFinal := some 20160512
    medLawCrime := some true
    sentence := some .suspended }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2021누47136-3 — 검증용(사후 검증)

법원의 결론: 규칙 밖의 쟁점에 대한 결론(처분 권한, 소의 이익, 절차 등)
[s56] 원문: "원고에게 다시 사전통지를 하거나 의견제출의 기회를 부여하지 않았다고 하여 그 절차에 어떠한 위법이 있다고 할 수 없다"

**미증명** (rule_gap): 행정절차법의 송달·사전통지는 규칙이 다루지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "피고는 2020. 7. 28. 원고에 대하여" -/
  f1 : w.dispDate = some 20200728

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20200728 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Admin.MedicalLicense.Cases.C2021Nu47136
