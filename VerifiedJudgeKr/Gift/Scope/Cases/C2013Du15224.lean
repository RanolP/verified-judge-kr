import VerifiedJudgeKr.Gift.Scope.Rules

/-!
# 대법원 2015-10-29 선고 2013두15224 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-10-29_2013두15224.md` (sha256 `d87edaba28b6e8b8…`).
문장 대장: `docs/gift2/ledger/2013두15224.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.ScopeLedger.Cases.C2013Du15224

namespace I1

/-!
## 쟁점 2013두15224-1 — 검증용(사후 검증)

법원의 결론: 과세할 수 있다(처분을 받아들인다)
[s13] 원문: "이러한 원심의 판단은 정당하고, 거기에 이중과세에 관한 법리를 오해한 위법이 없다"

이 판결이 스스로 세운 법리로 증명함: income_tax_recipient_only
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원고로부터 이 사건 주식을 저가로 양수한 소외 1 등에게 그 주식의 실지양도가액과 그 주식을 보충적 평가방법으로 평가한 가액과의 차액에 대하여 증여세를 부과하는 한편 원고에게 그 평가가액을 양도가액으로 하여 양도소득세를 부과한 것" -/
  f1 : w.reliedTaxPayer = some .otherPerson

theorem holding (w : World) (hf : Findings w) : ¬ IncomeTaxBar w := by
  simp [IncomeTaxBar, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reliedTaxPayer := some .otherPerson }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I4

/-!
## 쟁점 2013두15224-4 — 검증용(사후 검증)

법원의 결론: 과세할 수 없다
[s34] 원문: "법 제2조 제3항 등에 의하여 증여세를 부과할 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s33] 원문: "원고의 조부인 소외 2는 2006. 2. 28. 소외 3 회사에 이 사건 부동산을 증여하고" -/
  f1 : w.deal = .assetToCompany
  /-- [s33] 원문: "결손금이 7,896,809원에 그치는" -/
  f2 : w.deficit = some 7896809

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s34] 원문: "결손금 없는 법인에 재산을 증여하거나 결손법인에 과세대상에 이르지 않는 범위 내에서 재산을 증여한 경우에 해당" -/
  a1 : ¬ w.closed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Holds w .comprehensive := by
  intro h
  apply h.2
  refine Or.inr (Or.inl ⟨hf.f1, ?_⟩)
  rintro (hc | ⟨d, hd, hle⟩)
  · exact ha.a1 hc
  · rw [hf.f2] at hd
    cases hd
    exact absurd hle (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deal := .assetToCompany, deficit := some 7896809 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.Gift.ScopeLedger.Cases.C2013Du15224
