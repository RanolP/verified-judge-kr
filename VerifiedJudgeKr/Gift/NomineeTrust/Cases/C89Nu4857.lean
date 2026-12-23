import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1990-03-13 선고 89누4857 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-03-13_89누4857.md` (sha256 `e8fc085de1214d70…`).
문장 대장: `docs/gift45/ledger/89누4857.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C89Nu4857

namespace I1

/-!
## 쟁점 89누4857-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s12] 원문: "과연 원고에게 조세회피의 목적이 없었는지를 석명, 심리하여 위 규정의 적용여부를 판단하였어야 할 것임에도 불구하고 이에 이르지 아니한 채"

**미증명** (court_undetermined): 대법원은 명의신탁 약정에 터 잡은 등기라는 원심 인정은 수긍했으나, 조세회피 목적이 없었는지를 원심이 심리하지 않았다는 이유로 파기환송했다. 조세회피 목적의 유무와 증여의제 규정의 적용 여부는 판단하지 않았다. 등기일과 부동산이 토지인지 건물인지도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawAs = none
  /-- [s8] 원문: "이 사건 부동산이 원고 앞으로 등기가 이루어진 것" -/
  f3 : w.record = .landRegistry
  /-- [s8] 원문: "원고와 그 실질소유자인 소외인 사이의 명의신탁 약정에 터 잡은 사실" -/
  f4 : w.consent = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "원고와 그 실질소유자인 소외인 사이의 명의신탁 약정에 터 잡은 사실을 확정하고 있는 바, 기록에 비추어 위 판단은 정당하고" -/
  a1 : w.ownerDiffers

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Recorded w ∧ w.ownerDiffers := by
  exact ⟨by simp [Recorded, hf.f3], ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    record := .landRegistry
    consent := some true
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C89Nu4857
