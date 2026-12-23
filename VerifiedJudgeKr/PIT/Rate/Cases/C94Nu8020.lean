import VerifiedJudgeKr.PIT.Rate.Rules

/-!
# 대법원 1995-04-11 선고 94누8020 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-04-11_94누8020.md` (sha256 `fe5901285cc077f3…`).
문장 대장: `docs/pit104/ledger/94누8020.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Rate.Cases.C94Nu8020

namespace I1

/-!
## 쟁점 94누8020-1 — hold-out(사후 검증)

법원의 결론: 처분이 적용한 세율 구분의 요건을 갖췄다(적법)
[s13] 원문: "피고가 원고에 대하여 한 이 사건 과세처분이 적법하다고 판단한 것은 옳고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "이 사건 토지는 소득세법 제70조 제3항 제4호 소정의 미등기양도자산에 해당하고, 원고가 그 양도자에 해당한다는 이유로 피고가 원고에 대하여 한 이 사건 과세처분" -/
  f1 : w.applied = .unregistered
  /-- [s12] 원문: "같은 해 12.31. 이 사건 토지에 관하여 1990.11.30. 토지수용을 원인으로 한 송탄시 명의의 소유권이전등기를 마쳤으며" -/
  f2 : w.transferDate = some 19901130
  /-- [s12] 원문: "이 사건 토지를 비롯한 4필지의 토지를 매수하여" -/
  f3 : w.asset = .realEstate
  /-- [s12] 원문: "원고 등이 이 사건 토지의 양도당시 그 취득에 관한 등기를 하지 못한데에" -/
  f4 : w.reg = .absent
  /-- [s12] 원문: "4필지의 토지를 매수하여 그 대금을 완불한 다음" -/
  f5 : w.pricePaid = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "이 사건 토지가 같은법 시행령 제121조의2 제2호 소정의 “법률의 규정에 의하여 양도당시 그 자산의 취득에 관한 등기가 불가능한 자산”에 해당하지 아니함은 물론" -/
  a1 : ¬ w.excludedBy .legalBar
  /-- [s12] 원문: "전매이득을 취득할 목적으로 이를 취득한 이상 그 취득에 있어서 투기목적이 없다고 인정되지 아니하고" -/
  a2 : ¬ w.noEvasionPurpose
  /-- [s12] 원문: "원고 등이 이 사건 토지의 양도당시 그 취득에 관한 등기를 하지 못한데에 부득이한 사정이 있는 경우에 해당한다고 볼 수 없다" -/
  a3 : ¬ (w.noEvasionPurpose ∧ w.harshToBlame)

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Applies w := by
  rw [applies_unregistered hf.f1]
  refine ⟨?_, Or.inl hf.f3, ?_, ?_⟩
  · simp [Since, hf.f2]
  · simp [Registered, hf.f4]
  · intro h
    have h2 := h.2.1
    rw [hf.f5] at h2
    exact Bool.noConfusion h2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19901130
    asset := .realEstate }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Rate.Cases.C94Nu8020
