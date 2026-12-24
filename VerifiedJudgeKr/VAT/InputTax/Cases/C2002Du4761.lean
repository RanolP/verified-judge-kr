import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2003-12-11 선고 2002두4761 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-12-11_2002두4761.md` (sha256 `bfa5cec688d013b7…`).
문장 대장: `docs/vat17/ledger/2002두4761.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2002Du4761

namespace I1

/-!
## 쟁점 2002두4761-1 — 보정용

법원의 결론: 매입세액을 공제하지 않는다
[s10] 원문: "원심의 위와 같은 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: wrong_period
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1994. 7. 26. 이 사건 관리권을 경기벌크에 공급하였다 하여 같은 날짜를 작성연월일로 하고" -/
  f1 : w.issuedPeriod = some 19942

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "이 사건 관리권의 공급시기는 법 제9조 제1항 제2호에 따라 그 명의이전등록을 마친 1993. 11. 2.로 보아야 하고" -/
  a1 : w.supplyPeriod = some 19932

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Barred w := by
  have h : WrongPeriod w := Or.inr (Or.inl ⟨_, _, ha.a1, hf.f1, by decide⟩)
  simp [Barred, h]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    issuedPeriod := some 19942
    supplyPeriod := some 19932 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.InputTax.Cases.C2002Du4761
