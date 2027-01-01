import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 1992-04-28 선고 91누12660 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-04-28_91누12660.md` (sha256 `c39307681c48dc73…`).
문장 대장: `docs/acq10/ledger/91누12660.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C91Nu12660

namespace I1

/-!
## 쟁점 91누12660-1 — hold-out(사후 검증)

법원의 결론: 처분(신고)이 삼은 과세표준이 적법하다
[s14] 원문: "원심의 위와 같은 인정판단은 정당한 것으로 수긍이 되므로"

**미증명** (no_facts): 판결문에 처분이 과세표준으로 삼은 가액(분양가격 전부를 사실상의 취득가격으로 삼았다는 것, 공용부분 몫을 과세표준에 넣었다는 것)을 법원이 인정한 사실로 말하는 문장이 없다. 처분 내용은 원고의 주장을 소개하는 구절(s13)에만 나온다. 그래서 ActualBaseOk의 basis, CostGrounded·CostLawful의 costInBase를 전제할 수 없다. 법인장부 사유로 제5항 본문이 적용되고 분양가격 전부에 포함 근거가 있다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(1988.12.26. 법률 제4028호로 개정되기 전의 것) 제130조 제1항" -/
  f1 : w.lawBefore = some 4028
  /-- [m4] 원문: "같은법시행령(1991.12.31. 법률 제13536호로 개정되기 전의 것) 제82조의3 제2항" -/
  f2 : w.decreeBefore = some 13536
  /-- [s12] 원문: "이 사건 부동산을 원고에게 분양한 소외 코오롱건설주식회사의 법인장부에 나타난 분양가격" -/
  f3 : w.corpBooks = some true
  /-- [s12] 원문: "이 사건 부동산을 원고에게 분양한 소외 코오롱건설주식회사" -/
  f4 : w.cause = some .sale

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "소외 코오롱건설주식회사의 법인장부에 나타난 분양가격 전부가 사실상의 취득가격으로서" -/
  a1 : w.booksProve
  /-- [s14] 원문: "원심은 위 소외 회사의 장부에 기재된 분양가격 전부가, 원고가 이 사건 부동산 중 전유부분을 취득하기 위하여 거래상대방에게 지급한 일체의 비용(즉 사실상의 취득가격)이라고 판시한 것" -/
  a2 : w.paidAsPrice

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Para5 w ∧ CostGroundMet w .asPrice := by
  refine ⟨⟨?_, .corpBooks, ?_, hf.f3, ha.a1⟩, Or.inl ha.a2⟩
  · simp [OldRegime, lawOff, hf.f1]
  · simp [lawOn, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4028
    decreeBefore := some 13536
    corpBooks := some true
    cause := some .sale
    booksProve := True
    paidAsPrice := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.AcqBase.Cases.C91Nu12660
