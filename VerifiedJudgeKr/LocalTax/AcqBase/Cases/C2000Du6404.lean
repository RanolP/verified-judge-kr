import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 2002-06-14 선고 2000두6404 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-06-14_2000두6404.md` (sha256 `26efe66b426551b5…`).
문장 대장: `docs/acq10/ledger/2000두6404.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C2000Du6404

namespace I1

/-!
## 쟁점 2000두6404-1 — 보정용

법원의 결론: 처분(신고)이 삼은 과세표준이 위법하다
[s10] 원문: "원심의 위와 같은 인정 및 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(1994. 12. 22. 법률 제4794호로 개정되기 전의 것) 제104조 제4호, 제111조" -/
  f1 : w.lawBefore = some 4794
  /-- [m1] 원문: "구 지방세법시행령(1995. 12. 30. 대통령령 제14878호로 개정되기 전의 것) 제75조의2, 제76조" -/
  f2 : w.decreeBefore = some 14878
  /-- [s9] 원문: "원고가 호텔을 건축하면서" -/
  f3 : w.cause = some .construction
  /-- [s9] 원문: "피고가 조경공사비 및 조형물제작비를 호텔 건축물의 과세표준에 포함시켜" -/
  f4 : w.costInBase = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "호텔 주변의 조경은 호텔 건축물의 부대설비가 되는 것이 아니라 토지의 구성부분이 되는 데 불과하고 조형물 또한 호텔 외부 토지에 설치되어 거래상 독립한 권리의 객체성을 유지하고 있으며" -/
  a1 : w.otherObject

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : CostUnlawful w := by
  exact costUnlawful_of_out w hf.f4 (Or.inr (Or.inr (Or.inl ha.a1)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4794
    decreeBefore := some 14878
    cause := some .construction
    costInBase := some true
    otherObject := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.AcqBase.Cases.C2000Du6404
