import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1997-04-25 선고 96누16254 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-04-25_96누16254.md` (sha256 `aa6969aa33b2dad5…`).
문장 대장: `docs/pit_onehouse/ledger/96누16254.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C96Nu16254

namespace I1

/-!
## 쟁점 96누16254-1 — 옛 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s9] 원문: "주택의 연면적이 264㎡ 이상이 된다고 하여 이 사건 각 건물을 고급주택으로 본 것은 정당하고"

**미증명** (no_facts): Luxury w에는 양도가액과 가액 기준(LuxPrice), 단독주택 여부, 과세시가표준액 2천만 원 이상이 필요한데 판결문에는 연면적 264㎡ 이상이라는 판단만 있고 양도가액·과세시가표준액·양도일·단독주택 여부를 말하는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제5조 제6호 (자)목" -/
  f1 : w.lawBefore = some 4803
  /-- [m1] 원문: "구 소득세법시행령(1994. 12. 31. 대통령령 제14467호로 전문 개정되기 전의 것) 제15조 제5항 제1호 (가)목" -/
  f2 : w.decreeBefore = some 14467

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "주택의 면적에 상응하는 부분만큼은 주택의 면적으로 산입한 결과 주택의 연면적이 264㎡ 이상이 된다" -/
  a1 : ∃ f, w.floorArea = some f ∧ 26400 ≤ f

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    decreeBefore := some 14467
    floorArea := some 26400 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C96Nu16254
