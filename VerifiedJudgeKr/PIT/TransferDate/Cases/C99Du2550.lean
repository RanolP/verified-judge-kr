import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 2001-03-27 선고 99두2550 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-03-27_99두2550.md` (sha256 `121c9c32066625b4…`).
문장 대장: `docs/pit98/ledger/99두2550.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C99Du2550

namespace I1

/-!
## 쟁점 99두2550-1 — 보정용

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 맞다(시기 판단에서 처분이 적법하다)
[s8] 원문: "이 사건 토지의 취득시기는 시행령 제162조 제1항에 따라 위 대금청산일인 1988. 11. 16.로 보아야 할 것이다"

이 판결이 스스로 세운 법리로 증명함: site_fixed
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (11개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s8] 원문: "이 사건 토지의 취득시기는" -/
  f3 : w.acquisition = true
  /-- [s7] 원문: "1988. 11. 16. 분양대금을 완납한 사실" -/
  f4 : w.paid = some 19881116
  /-- [s7] 원문: "피고는 이 사건 토지 중 원고 지분의 양도차익을 계산함에 있어서 취득시기를 위 대금청산일인 1988. 11. 16.이라고 보아 이 사건 양도소득세 부과처분을 한 사실" -/
  f5 : w.premise = some (.on 19881116)
  /-- [s7] 원문: "1996. 8. 13. 이 사건 토지를 소외 서일석유 주식회사에게 양도한 사실" -/
  f6 : w.transferDate = some 19960813
  /-- [s8] 원문: "소외 공사는 1986. 12. 3. 위 주거단지 조성사업에 따라 조성된 토지 중 이미 위치와 경계가 특정되어 있던 이 사건 상업용지를 원고 등 3인에게 분양하면서" -/
  f7 : w.contract = some 19861203
  /-- [s7] 원문: "1991. 6. 28. 이 사건 토지에 관한 소유권이전등기를 경료" -/
  f8 : w.reg = some 19910628
  /-- [s8] 원문: "1990. 6. 21. 이 사건 상업용지의 지번 및 지적이 확정되자" -/
  f9 : w.completion = some 19900621
  /-- [s8] 원문: "이미 위치와 경계가 특정되어 있던 이 사건 상업용지를 원고 등 3인에게 분양하면서" -/
  f10 : w.siteFixed = true
  /-- [s7] 원문: "대금 265,100,000원에 분양받아" -/
  f11 : w.fixedPrice = true

theorem holding (w : World) (hf : Findings w) : (¬ PaymentExcepted w → Lawful w) ∧ ¬ Unfinished w := by
  exact ⟨fun h => (Timing.pay h (newAct_of_date (by simp [hf.f1]) (by simp [decreeAllows, hf.f2]) (by decide)) (.paid 19881116 hf.f4)).lawful hf.f5 (by simp [Premise.Fits]), fun h => h.2.1 ⟨hf.f10, hf.f11⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acquisition := true
    paid := some 19881116
    premise := some (.on 19881116)
    transferDate := some 19960813
    contract := some 19861203
    reg := some 19910628
    completion := some 19900621
    siteFixed := true
    fixedPrice := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TransferDate.Cases.C99Du2550
