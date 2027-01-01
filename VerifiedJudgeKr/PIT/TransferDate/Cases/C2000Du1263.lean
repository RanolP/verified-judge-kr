import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 2001-07-13 선고 2000두1263 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-07-13_2000두1263.md` (sha256 `31f89395b21f180a…`).
문장 대장: `docs/pit98/ledger/2000두1263.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C2000Du1263

namespace I1

/-!
## 쟁점 2000두1263-1 — 보정용

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 맞다(시기 판단에서 처분이 적법하다)
[s9] 원문: "이 사건 대지의 양도일은 대금청산일인 1997. 8. 2.이라 할 것이고"

이 판결이 스스로 세운 법리로 증명함: uniform_date
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1998. 12. 28. 법률 제5580호로 개정되기 전의 것) 제89조 제3호, 제98조" -/
  f1 : w.lawBefore = some 5580
  /-- [m1] 원문: "구 소득세법시행령(1999. 12. 31. 대통령령 제16664호로 개정되기 전의 것) 제154조, 제155조 제5항, 제162조" -/
  f2 : w.decreeBefore = some 16664
  /-- [s9] 원문: "1997. 8. 2. 소외 조합으로부터 위 매매잔금을 지급받아 그 대금청산을 하였다는 것" -/
  f3 : w.paid = some 19970802
  /-- [s9] 원문: "원고가 1994. 12. 24. 이 사건 대지를 소외 조합에 매도하는 계약을 체결" -/
  f4 : w.contract = some 19941224
  /-- [s9] 원문: "이 사건 대지를 소외 조합에 매도하는 계약" -/
  f5 : w.kind = .sale
  /-- [s9] 원문: "이 사건 대지의 양도일은" -/
  f6 : w.acquisition = false
  /-- [s10] 원문: "원고가 혼인한 날인 1996. 5. 20." -/
  f7 : w.marriage = some 19960520

theorem holding (w : World) (hf : Findings w) : ¬ PaymentExcepted w → Timing w .payment 19970802 ∧ MarriedOverYear w := by
  intro h
  have ht : Timing w .payment 19970802 := .pay h (newAct_of_date (by simp [hf.f1]) (by simp [decreeAllows, hf.f2]) (by decide)) (.paid 19970802 hf.f3)
  exact ⟨ht, 19960520, 19970802, hf.f7, ht, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5580
    decreeBefore := some 16664
    paid := some 19970802
    contract := some 19941224
    marriage := some 19960520 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TransferDate.Cases.C2000Du1263
