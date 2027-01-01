import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 2001-07-27 선고 99두8268 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-07-27_99두8268.md` (sha256 `0f677874184f7708…`).
문장 대장: `docs/pit98/ledger/99두8268.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C99Du8268

namespace I2

/-!
## 쟁점 99두8268-2 — 보정용

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 맞다(시기 판단에서 처분이 적법하다)
[s13] 원문: "구 소득세법시행령(1998. 12. 31. 대통령령 제15969호로 개정되기 전의 것) 제162조 소정의 양도시기(이 사건의 경우에는 대금 청산일)를 기준으로 판정하여야 하는 것"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1998. 12. 28. 법률 제5580호로 개정되기 전의 것) 제98조" -/
  f1 : w.lawBefore = some 5580
  /-- [s13] 원문: "구 소득세법시행령(1998. 12. 31. 대통령령 제15969호로 개정되기 전의 것) 제162조" -/
  f2 : w.decreeBefore = some 15969
  /-- [s12] 원문: "그 매매에 관한 본계약이 이루어져" -/
  f3 : w.kind = .sale
  /-- [s12] 원문: "그 매매에 관한 본계약이 이루어져 잔금을 수령하고(1995. 4. 6.)" -/
  f4 : w.paid = some 19950406
  /-- [s13] 원문: "특별부가세에 준용되는 구 소득세법시행령(1998. 12. 31. 대통령령 제15969호로 개정되기 전의 것) 제162조 소정의 양도시기" -/
  f5 : w.acquisition = false
  /-- [s12] 원문: "원고 법인이 이 사건 토지를 취득(1993. 12. 27.)한 후" -/
  f6 : w.acqDate = some 19931227

theorem holding (w : World) (hf : Findings w) : ¬ PaymentExcepted w → Timing w .payment 19950406 ∧ HeldOverYear w := by
  intro h
  have ht : Timing w .payment 19950406 := .pay h (newAct_of_date (by simp [hf.f1]) (by simp [decreeAllows, hf.f2]) (by decide)) (.paid 19950406 hf.f4)
  exact ⟨ht, .payment, 19950406, ht, Or.inr ⟨hf.f5, 19931227, hf.f6, by decide⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5580
    decreeBefore := some 15969
    kind := .sale
    paid := some 19950406
    acqDate := some 19931227 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.TransferDate.Cases.C99Du8268
