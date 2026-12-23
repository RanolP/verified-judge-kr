import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1997-05-30 선고 96누10072 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-05-30_96누10072.md` (sha256 `cc3ce5b392aadc5a…`).
문장 대장: `docs/pit96/ledger/96누10072.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C96Nu10072

namespace I1

/-!
## 쟁점 96누10072-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s10] 원문: "실지거래가액에 의하여 판시 임야의 양도차익을 산정하여야 한다고 판단한 것은 옳고"

**미증명** (vocab_gap): 법원은 수정신고기한 안에 실지거래가액으로 수정신고하며 증빙서류를 냈으므로 구 시행령 제170조 제4항 제3호에 따라 실지거래가액에 의한다고 했다. World에는 수정신고와 수정신고기한 내 증빙 제출을 담는 어휘가 없다(final은 확정신고 내용, docsByFinalDeadline은 확정신고기한까지의 제출). 그래서 FilingGround w(docs)를 세울 수 없다. 과세관청이 실지거래가액으로 처분했다는 구절도 없다. 시기(EraB)만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "판시 임야의 양도차익" -/
  f1 : w.asset = .realty
  /-- [s10] 원문: "원고가 당초 기준시가에 의하여 과세표준확정신고를 하였다가 실지거래가액에 의하여 수정신고를 한 것" -/
  f2 : w.final = .standard
  /-- [m1] 원문: "구 소득세법(1993. 12. 31. 법률 제4661호로 개정되기 전의 것) 제23조 제4항 제1호" -/
  f3 : w.lawBefore = some 4661
  /-- [m1] 원문: "구 소득세법시행령(1993. 12. 31. 대통령령 제14083호로 개정되기 전의 것) 제170조 제4항 제3호" -/
  f4 : w.decreeBefore = some 14083
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.transferDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.assessDate = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "원고가 과세표준수정신고기한 내에 실지거래가액을 확인할 수 있는 증빙서류를 제출한 이상" -/
  a1 : w.filingConfirmed

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : EraB w := by
  exact ⟨⟨by simp [LawHas, Has, hf.f5, hf.f3], by simp [LawLacks, Lacks, hf.f5, hf.f3], Or.inl hf.f1⟩,
    by simp [Dec1996Off, Lacks, hf.f6, hf.f4]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    final := .standard
    lawBefore := some 4661
    decreeBefore := some 14083
    filingConfirmed := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 96누10072-2 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s13] 원문: "위 조항 단서가 기준시가에 의한 과세보다 실지거래가액에 의한 과세가 납세자에게 유리한 경우만을 한정하여 대통령령에 위임한 것이라고는 할 수 없고"

**미증명** (rule_gap): 쟁점은 구 소득세법 제23조 제4항 제1호 단서의 위임 범위와 구 시행령 제170조 제4항 제3호가 조세법률주의·포괄위임금지원칙에 어긋나는지이다. 규칙은 조문의 효력(위헌·무효 여부)을 다루지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1993. 12. 31. 법률 제4661호로 개정되기 전의 것) 제23조 제4항 제1호" -/
  f1 : w.lawBefore = some 4661
  /-- [m1] 원문: "구 소득세법시행령(1993. 12. 31. 대통령령 제14083호로 개정되기 전의 것) 제170조 제4항 제3호" -/
  f2 : w.decreeBefore = some 14083

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4661
    decreeBefore := some 14083 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Basis.Cases.C96Nu10072
