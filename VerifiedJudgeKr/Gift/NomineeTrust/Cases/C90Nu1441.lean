import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1990-11-23 선고 90누1441 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-11-23_90누1441.md` (sha256 `564cd049a4926420…`).
문장 대장: `docs/gift45/ledger/90누1441.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C90Nu1441

namespace I1

/-!
## 쟁점 90누1441-1 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s9] 원문: "증여로 의제한 이 사건 과세처분을 정당하다고 한 것은 위 증여의제 규정에 관한 법리를 오해하였다고 할 것이므로"

**미증명** (no_facts): 대법원은 '조세회피의 목적이 있었다고 단정할 수 없는 것'이라고만 했고, 조세회피 목적이 없었다고 적극적으로 판단한 구절이 없다. 그래서 Excepted w(NoAvoidance)에 필요한 ¬ w.avoidance 또는 ¬ w.giftTaxAvoidance를 전제로 받을 수 없다. 대법원은 원심의 법리오해를 이유로 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawAs = none
  /-- [s8] 원문: "1985.4.2. 위 건축 중인 건물, 토지 및 공장, 기계 등을 소외 대성산소주식회사에게 양도한 후 같은 해 5.18. 공장건물이 준공되자 6.4. 그 건물에 관하여 원고 단독명의로 소유권보존등기를 마치고" -/
  f3 : w.regDate = some 19850604
  /-- [s8] 원문: "그 건물에 관하여 원고 단독명의로 소유권보존등기를 마치고" -/
  f4 : w.asset = .building
  /-- [s8] 원문: "원고 단독명의로 소유권보존등기를 마치고" -/
  f5 : w.record = .landRegistry

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "원고가 자기 명의로 된 위 소외 1, 소외 2의 지분에 관하여" -/
  a1 : w.ownerDiffers

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : NameLent w ∧ Lacks w 4283 19910101 := by
  refine ⟨⟨?_, ?_, ?_, ha.a1⟩, ?_⟩
  · simp [Has, hf.f1, hf.f2, hf.f3]
  · simp [Target, Lacks, hf.f1, hf.f3, hf.f4]
  · simp [Recorded, hf.f5]
  · simp [Lacks, hf.f1, hf.f3]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regDate := some 19850604
    asset := .building
    record := .landRegistry
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C90Nu1441
