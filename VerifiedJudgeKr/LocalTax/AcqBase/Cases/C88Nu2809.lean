import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 1990-07-10 선고 88누2809 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-07-10_88누2809.md` (sha256 `1610091c9b4f0886…`).
문장 대장: `docs/acq10/ledger/88누2809.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C88Nu2809

namespace I1

/-!
## 쟁점 88누2809-1 — hold-out(사후 검증)

법원의 결론: 처분(신고)이 삼은 과세표준이 위법하다
[s8] 원문: "이 건 부과처분은 그 초과부분에 한하여 위법하다고 판시하였는바, 기록에 비추어 살펴보면 원심의 위와 같은 사실인정은 이를 수긍할 수 있고 그 판단 또는 옳다고 여겨지며"

**미증명** (vocab_gap): 법원은 처분이 삼은 금액(수급인 회사 건축공사비의 1/2)이 장부로 입증되는 사실상의 취득가격(도급금액과 부가가치세 합계 662,970,000원)을 넘는 부분만 위법하다고 했다. World에는 사실상의 취득가격의 금액을 담는 필드도, 처분 금액이 그 금액을 넘으면 위법하다는 규칙 술어도 없다. 초과분을 '비용 하나'(costKind)로 옮기려면 그것이 약정 대가가 아니라는 판단을 사실 필드에 숨기게 되어 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s8] 원문: "원고의 지분에 대하여는 수급인으로서 신축공사를 시행하였고" -/
  f3 : w.cause = some .construction
  /-- [s8] 원문: "위 소외 회사의 건축공사비의 1/2을 원고의 취득가액으로 보고 이를 과세표준으로 한 이 건 부과처분" -/
  f4 : w.basis = some .actual
  /-- [s8] 원문: "위 소외 회사의 장부에 의하여 입증되는 공사도급금액 및 그 부가가치세액 합계 금 662,970,000원" -/
  f5 : w.corpBooks = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "원고가 이 사건 건물 중 자신의 지분을 취득하는데 소요된 비용은 위 소외 회사의 장부에 의하여 입증되는 공사도급금액 및 그 부가가치세액 합계 금 662,970,000원으로 보아야 한다" -/
  a1 : w.booksProve

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cause := some .construction
    basis := some .actual
    corpBooks := some true
    booksProve := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.AcqBase.Cases.C88Nu2809
