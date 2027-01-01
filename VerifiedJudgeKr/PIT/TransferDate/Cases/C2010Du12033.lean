import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 2012-12-13 선고 2010두12033 (양도소득세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-12-13_2010두12033.md` (sha256 `e67e5e437fd2208c…`).
원심: 서울고등법원 2010-06-03 선고 2009누36721, precedent-kr `세무/하급심/서울고등법원_2010-06-03_2009누36721.md` (sha256 `0b6c55975506fd73…`).
제1심: 수원지방법원 2009-10-28 선고 2009구합7685, precedent-kr `세무/하급심/수원지방법원_2009-10-28_2009구합7685.md` (sha256 `84339ddf6bf747dc…`).
문장 대장: `docs/pit98/ledger/2010두12033.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C2010Du12033

namespace I1

/-!
## 쟁점 2010두12033-1 — 보정용

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 맞다(시기 판단에서 처분이 적법하다)
[s16] 원문: "원심의 위와 같은 판단은 앞서 본 법리에 기초한 것으로 보이고, 거기에 상고이유에서 주장하는 바와 같이 실질과세의 원칙 및 세법해석의 원칙이나 양도 자산의 취득시기 및 보유기간 등에 관한 법리를 오해하는 등의 위법이 없다"

이 판결이 스스로 세운 법리로 증명함: union_right_buyer
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2006. 12. 30. 법률 제8144호로 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 8144
  /-- [m1] 원문: "구 소득세법 시행령(2007. 2. 28. 대통령령 제19890호로 개정되기 전의 것) 제162조 제2항" -/
  f2 : w.decreeBefore = some 19890
  /-- [s15] 원문: "이 사건 신축아파트의 보유기간은 이 사건 신축아파트의 취득일부터" -/
  f3 : w.acquisition = true
  /-- [제1심 수원지방법원 2009-10-28 선고 2009구합7685 · b21] 원문: "이 사건 신축주택은 2006. 1. 27. 사용승인을 받았다."
  상급심에서 파기·배척되지 않음: 처분 경위의 다툼 없는 사실(b27). 원심이 제1심을 인용(a11-a13)했고 상고 기각(s25) -/
  f4 : w.useApproval = some 20060127
  /-- [제1심 수원지방법원 2009-10-28 선고 2009구합7685 · b22] 원문: "2006. 5. 22. 이를 17억 1,000만 원에 양도하였다."
  상급심에서 파기·배척되지 않음: 처분 경위의 다툼 없는 사실(b27) -/
  f5 : w.transferDate = some 20060522
  /-- [제1심 수원지방법원 2009-10-28 선고 2009구합7685 · b45] 원문: "원고 부부를 조합원으로 한 도곡동제1차아파트재건축조합이 건설한 이 사건 신축주택"
  상급심에서 파기·배척되지 않음: 원심이 같은 말로 판단했고(a38) 조합이 건설한 조합원 분양 주택이라는 점은 상고이유로 다투어지지 않음 -/
  f6 : w.memberHousing = true
  /-- [제1심 수원지방법원 2009-10-28 선고 2009구합7685 · b18] 원문: "원고 부부는 2003. 12. 22. 위 매매계약에 따른 매매대금을 모두 지급하고"
  상급심에서 파기·배척되지 않음: 처분 경위의 다툼 없는 사실이고 원심이 제1심을 인용했으며 상고가 기각됨 -/
  f7 : w.unionRightBought = some 20031222
  /-- [제1심 수원지방법원 2009-10-28 선고 2009구합7685 · b22] 원문: "원고 부부는 2006. 3. 28. 이 사건 신축주택에 관하여 소유권보존등기를 마친 뒤"
  상급심에서 파기·배척되지 않음: 처분 경위의 다툼 없는 사실이고 원심이 제1심을 인용했으며 상고가 기각됨 -/
  f8 : w.houseRegistered = some 20060328
  /-- [원심 서울고등법원 2010-06-03 선고 2009누36721 · a44] 원문: "이 사건 신축주택의 사용승인일부터 위 신축주택의 양도일까지의 기간을 보유기간으로 하여 위 신축주택의 양도소득에 대해 양도소득세를 부과한 이 사건 처분"
  상급심에서 파기·배척되지 않음: 처분의 내용에 관한 원심의 서술이고 대법원은 처분이 적법하다는 원심을 수긍함(s15·s16) -/
  f9 : w.premise = some (.on 20060127)

theorem holding (w : World) (hf : Findings w) : ¬ Clause4Else w → ¬ w.special → Lawful w ∧ HouseHeldFrom w := by
  intro hc hs
  have ht : Timing w .approval 20060127 := .built 20060127 (newAct_of_date (by simp [hf.f1]) (by simp [decreeAllows, hf.f2]) (by decide)) (Or.inr hf.f6) hc hf.f4
  exact ⟨ht.lawful hf.f9 rfl, hs, 20031222, 20060127, 20060328, 20060522, hf.f7, ht, hf.f8, hf.f5, by decide, by decide, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 8144
    decreeBefore := some 19890
    acquisition := true
    useApproval := some 20060127
    transferDate := some 20060522
    memberHousing := true
    unionRightBought := some 20031222
    houseRegistered := some 20060328
    premise := some (.on 20060127) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TransferDate.Cases.C2010Du12033
