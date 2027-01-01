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

이 판결이 스스로 세운 법리로 증명함: expropriation_is_transfer, relative_bar, unavoidable
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "이 사건 토지는 소득세법 제70조 제3항 제4호 소정의 미등기양도자산에 해당하고, 원고가 그 양도자에 해당한다는 이유로 피고가 원고에 대하여 한 이 사건 과세처분" -/
  f1 : w.applied = .unregistered
  /-- [s12] 원문: "같은 해 12.31. 이 사건 토지에 관하여 1990.11.30. 토지수용을 원인으로 한 송탄시 명의의 소유권이전등기를 마쳤으며" -/
  f2 : w.transferDate = some 19901130
  /-- [s12] 원문: "이 사건 토지를 비롯한 4필지의 토지를 매수하여" -/
  f3 : w.asset = .realEstate
  /-- [s12] 원문: "이 사건 토지에 관하여는 농지인 관계로 위 소유권이전등기를 마치지 못하고 소유권이전청구권보전의 가등기만을 마쳐 두었고" -/
  f4 : w.reg = .absent
  /-- [s12] 원문: "4필지의 토지를 매수하여 그 대금을 완불한 다음" -/
  f5 : w.pricePaid = true
  /-- [s12] 원문: "그 취득에 관한 등기가 불가능함을 처음부터 알고 전매이득을 취득할 목적으로 이를 취득한" -/
  f6 : w.resalePurpose = some true
  /-- [s12] 원문: "이 사건 토지에 관하여는 농지인 관계로 위 소유권이전등기를 마치지 못하고" -/
  f7 : w.farmlandBar = some true

theorem holding (w : World) (hf : Findings w) : Applies w ∧ ¬ LegalBarExcepted w ∧ ¬ UnavoidableExcepted w := by
  refine ⟨?_, fun h => h.2.2 hf.f7, fun h => h.2.2.1 hf.f6⟩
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
    asset := .realEstate
    resalePurpose := some true
    farmlandBar := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Rate.Cases.C94Nu8020
