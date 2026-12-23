import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1993-09-14 선고 93누2360 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-09-14_93누2360.md` (sha256 `f6c27efc14500c6d…`).
문장 대장: `docs/pit96/ledger/93누2360.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C93Nu2360

namespace I1

/-!
## 쟁점 93누2360-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s9] 원문: "논지는 결국 원심의 전권에 속하는 증거의 취사판단과 사실의 인정을 비난하는 것에 지나지 아니하여 받아들일 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "1989.3.15. 매매잔대금이 청산된 이 사건 토지" -/
  f1 : w.transferDate = some 19890315
  /-- [s14] 원문: "1989.3.15. 매매잔대금이 청산된 이 사건 토지" -/
  f2 : w.asset = .realty
  /-- [m1] 원문: "구 소득세법시행령(1989.8.1. 대통령령 제12767호로 개정되기 전의 것) 제115조 제2항" -/
  f3 : w.decreeBefore = some 12767

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "원고가 제출한 증빙서류에 의하여 이 사건 토지의 취득 및 양도 당시의 실지거래가액을 확인할 수 없다고 본 점, 갑 제7호증의 2의 기재 내용 중 이 사건 토지의 양도 당시의 실지거래가액에 관한 부분을 배척한 점)에 관한 원심의 인정판단은 원심판결이 설시한 증거관계에 비추어 정당한 것으로 수긍이 되고" -/
  a1 : ¬ w.filingConfirmed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ FilingGround w := by
  refine not_filing_of_not_confirmed w ?_ ha.a1
  intro h
  have h2 := h.2
  simp [LawHas, Has, hf.f1] at h2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19890315
    decreeBefore := some 12767 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C93Nu2360
