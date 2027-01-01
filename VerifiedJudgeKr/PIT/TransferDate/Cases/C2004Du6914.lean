import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 2005-05-13 선고 2004두6914 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-05-13_2004두6914.md` (sha256 `064e25e6a251f3ea…`).
문장 대장: `docs/pit98/ledger/2004두6914.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C2004Du6914

namespace I1

/-!
## 쟁점 2004두6914-1 — 보정용

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 어긋난다(시기 판단에서 처분이 위법하다)
[s9] 원문: "원심이 이 사건 처분에서 정한 양도소득세의 귀속연도가 실제와 달리 잘못된 위법이 있어 이 사건 처분을 전부 취소한다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: deposit_settles
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [m1] 원문: "구 소득세법시행령(1998. 12. 31. 대통령령 제15969호로 개정되기 전의 것) 제162조 제1항" -/
  f2 : w.decreeBefore = some 15969
  /-- [s7] 원문: "이 사건 토지의 양도시기는" -/
  f3 : w.acquisition = false
  /-- [s7] 원문: "수용재결을 하였으나" -/
  f4 : w.kind = .expropriation
  /-- [s7] 원문: "수용시기를 1998. 9. 30.로 하는 수용재결" -/
  f5 : w.expStart = some 19980930
  /-- [s7] 원문: "원고의 손실보상금 수령거절에 따라 1998. 9. 28. 위 손실보상금이 공탁되고" -/
  f6 : w.deposit = some (19980928, .refused)
  /-- [s7] 원문: "이 사건 토지에 관하여는 1999. 2. 11. 경기도 명의로 소유권이전등기를 경료" -/
  f7 : w.reg = some 19990211

theorem holding (w : World) (hf : Findings w) : ¬ PaymentExcepted w → Timing w .payment 19980928 := by
  exact fun h => .pay h (newAct_of_date (by simp [hf.f1]) (by simp [decreeAllows, hf.f2]) (by decide)) (.deposit 19980928 hf.f4 hf.f6)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 15969
    kind := .expropriation
    expStart := some 19980930
    deposit := some (19980928, .refused)
    reg := some 19990211 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TransferDate.Cases.C2004Du6914
