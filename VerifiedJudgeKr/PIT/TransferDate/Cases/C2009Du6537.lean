import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 2011-09-08 선고 2009두6537 (양도소득세경정신청에대한거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-09-08_2009두6537.md` (sha256 `4c911f281147c7ed…`).
문장 대장: `docs/pit98/ledger/2009두6537.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C2009Du6537

namespace I1

/-!
## 쟁점 2009두6537-1 — 보정용

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 어긋난다(시기 판단에서 처분이 위법하다)
[s17] 원문: "이 사건 아파트의 양도가 1세대 1주택 비과세대상에 해당하여 피고의 이 사건 처분이 위법하다고 한 결론은 정당하므로"

이 판결이 스스로 세운 법리로 증명함: member_balance
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2009. 12. 31. 법률 제9897호로 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 9897
  /-- [m1] 원문: "구 소득세법 시행령(2007. 2. 28. 대통령령 제19890호로 개정되기 전의 것) 제154조 제1항, 제162조" -/
  f2 : w.decreeBefore = some 19890
  /-- [s16] 원문: "이 사건 재건축아파트에 대한 소유권을 사실상 취득하였고" -/
  f3 : w.acquisition = true
  /-- [s11] 원문: "2004. 10. 28. 재건축조합과 이 사건 재건축아파트에 관하여 분양대금을 95,448,000원으로 한 분양계약을 체결" -/
  f4 : w.contract = some 20041028
  /-- [s12] 원문: "2006. 11. 15. 위 분양대금의 잔금 19,089,600원을 지급하고" -/
  f5 : w.paid = some 20061115
  /-- [s12] 원문: "이 사건 재건축아파트가 완성된 후인 2006. 11. 15. 위 분양대금의 잔금 19,089,600원을 지급하고" -/
  f6 : w.balanceAfterDone = some true
  /-- [s14] 원문: "2006. 9. 18. 이를 양도한 후" -/
  f7 : w.otherHouseSold = some 20060918
  /-- [s11] 원문: "재건축조합과 이 사건 재건축아파트에 관하여 분양대금을 95,448,000원으로 한 분양계약을 체결" -/
  f8 : w.memberHousing = true

theorem holding (w : World) (hf : Findings w) : (¬ PaymentExcepted w → HouseAfterSale w) ∧ ¬ BuiltClause w := by
  exact ⟨fun h => ⟨20061115, 20060918, .pay h (newAct_of_date (by simp [hf.f1]) (by simp [decreeAllows, hf.f2]) (by decide)) (.paid 20061115 hf.f5), hf.f7, by decide⟩, fun h => h.2 hf.f6⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9897
    decreeBefore := some 19890
    acquisition := true
    contract := some 20041028
    paid := some 20061115
    balanceAfterDone := some true
    otherHouseSold := some 20060918
    memberHousing := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TransferDate.Cases.C2009Du6537
