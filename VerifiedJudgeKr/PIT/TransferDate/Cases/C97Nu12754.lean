import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 1998-02-27 선고 97누12754 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-02-27_97누12754.md` (sha256 `0c9df6116bdf837c…`).
문장 대장: `docs/pit98/ledger/97누12754.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C97Nu12754

namespace I1

/-!
## 쟁점 97누12754-1 — hold-out(사후 검증)

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 어긋난다(시기 판단에서 처분이 위법하다)
[s10] 원문: "원심의 이와 같은 인정과 판단은 정당한 것으로 수긍할 수 있고"

이 판결이 스스로 세운 법리로 증명함: permit_retroactive
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제27조" -/
  f1 : w.lawBefore = some 4803
  /-- [m1] 원문: "구 소득세법시행령(1994. 12. 31. 대통령령 제14467호로 전문 개정되기 전의 것) 제53조 제1항 제1호" -/
  f2 : w.decreeBefore = some 14467
  /-- [s10] 원문: "이 사건 각 토지의 양도시기는" -/
  f3 : w.acquisition = false
  /-- [s10] 원문: "원고가 1990. 7. 29. 소외인에게 이 사건 각 토지를 대금 24,200,000원에 매도하기로 하는 매매계약을 체결" -/
  f4 : w.contract = some 19900729
  /-- [s10] 원문: "같은 해 8. 29. 잔금 20,000,000원을 각 수령하였다" -/
  f5 : w.paid = some 19900829
  /-- [s10] 원문: "매도하기로 하는 매매계약을 체결" -/
  f6 : w.kind = .sale

theorem holding (w : World) (hf : Findings w) : ¬ PaymentExcepted w → Timing w .payment 19900829 := by
  exact fun h => .pay h (newAct_of_date (by simp [hf.f1]) (by simp [decreeAllows, hf.f2]) (by decide)) (.paid 19900829 hf.f5)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    decreeBefore := some 14467
    contract := some 19900729
    paid := some 19900829 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TransferDate.Cases.C97Nu12754
