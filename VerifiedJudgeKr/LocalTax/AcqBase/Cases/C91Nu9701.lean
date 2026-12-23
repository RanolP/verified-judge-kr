import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 1992-05-08 선고 91누9701 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-05-08_91누9701.md` (sha256 `768e9a8c9f1e0d81…`).
문장 대장: `docs/acq10/ledger/91누9701.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C91Nu9701

namespace I1

/-!
## 쟁점 91누9701-1 — hold-out(사후 검증)

법원의 결론: 처분(신고)이 삼은 과세표준이 적법하다
[s9] 원문: "이는 위 부동산에 대한 사실상의 취득가액이 된다 할 것이다"

**미증명** (no_facts): 판결문에 피고의 처분이 과세표준으로 삼은 가액(장부가액 650,000,000원을 사실상의 취득가격으로 삼았는지)을 말하는 문장이 없어 ActualBaseOk의 basis를 전제할 수 없다. 구법 표기가 없고 취득일의 상한을 말하는 구절도 없어 OldRegime도 끌어낼 수 없다. 법인장부 사유(GroundMet w .corpBooks)가 충족된다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s7] 원문: "소외인이 1988.10.8. 원고 회사를 설립하여 그 대표이사가 된 후 동인 소유의 위 부동산을 원고 회사에 현물출자하기 위해" -/
  f3 : 19881008 ≤ w.acqDate
  /-- [s9] 원문: "감정한 가액을 그대로 원고 회사의 장부에 취득가액으로 기재하였다" -/
  f4 : w.corpBooks = some true
  /-- [s9] 원문: "원고 회사의 장부" -/
  f5 : w.acquirerCorp = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "그 가액이 형식상의 가액에 불과한 것으로 되는 것이 아니라 이는 위 부동산에 대한 사실상의 취득가액이 된다 할 것이다" -/
  a1 : w.booksProve

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : GroundMet w .corpBooks := by
  refine ⟨?_, hf.f4, ha.a1⟩
  simp only [lawOn, hf.f1]
  exact Nat.le_trans (by decide) hf.f3

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acqDate := 19881101
    corpBooks := some true
    acquirerCorp := some true
    booksProve := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.AcqBase.Cases.C91Nu9701
