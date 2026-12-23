import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 1989-01-31 선고 86누811 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-01-31_86누811.md` (sha256 `752c8c67f9ede429…`).
문장 대장: `docs/acq10/ledger/86누811.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C86Nu811

namespace I1

/-!
## 쟁점 86누811-1 — hold-out(사후 검증)

법원의 결론: 처분(신고)이 삼은 과세표준이 위법하다
[s32] 원문: "원심의 위 사실인정과 판단은 옳게 수긍되고"

이 판결이 스스로 세운 법리로 증명함: construction_interest
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 지방세법(1984.12.31. 법률 제3757호로 개정되기 전의 것) 제111조 제1항" -/
  f1 : w.lawBefore = some 3757
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s31] 원문: "원고가 이 사건 부동산을 경락취득함에 있어서" -/
  f3 : w.cause = some .sale
  /-- [s31] 원문: "차입한 건설자금의 이자로 지급된 것이 있음을 전제로 하여 과세표준으로 삼은 이 사건 과세처분" -/
  f4 : w.costKind = some .constructionInterest
  /-- [s31] 원문: "차입한 건설자금의 이자로 지급된 것이 있음을 전제로 하여 과세표준으로 삼은 이 사건 과세처분" -/
  f5 : w.costInBase = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s31] 원문: "그 경락대금 430,000,000원의 지급을 위하여 특별히 금원을 차입하거나 차입한 건설자금의 이자로 지급한 것이 없다는 사실을 인정한 다음" -/
  a1 : ¬ w.loanForAcq

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : CostBarredOn w .named := by
  refine ⟨hf.f5, ?_⟩
  intro h
  simp only [CostGroundMet, NamedIn, hf.f4] at h
  exact ha.a1 h.2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 3757
    cause := some .sale
    costKind := some .constructionInterest
    costInBase := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.AcqBase.Cases.C86Nu811
