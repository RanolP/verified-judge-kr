import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 2007-06-14 선고 2006두16854 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-06-14_2006두16854.md` (sha256 `4e40974f4c25ef2e…`).
문장 대장: `docs/pit_onehouse/ledger/2006두16854.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2006Du16854

namespace I1

/-!
## 쟁점 2006두16854-1 — 보정용

법원의 결론: 1세대1주택이나 고가주택이어서 기준금액 초과분만 과세한다
[s9] 원문: "이 사건 분양권이 1세대 1주택으로 의제되는 고가주택에 해당하므로 그 양도차익에 대하여도 장기보유특별공제를 적용해야 하고"

이 판결이 스스로 세운 법리로 증명함: high_price_right
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2005. 12. 31. 법률 제7837호로 개정되기 전의 것) 제89조 제3호" -/
  f1 : w.lawBefore = some 7837
  /-- [s9] 원문: "재건축조합과 분양주택(전용면적 161.47㎡)에 관하여 공급계약을 체결한 후 2004. 4. 20. 서울레미콘 주식회사에게 이 사건 분양권을 18억 5,000만 원에 양도한 사실" -/
  f2 : w.subject = .memberRight
  /-- [s9] 원문: "2004. 4. 20. 서울레미콘 주식회사에게 이 사건 분양권을 18억 5,000만 원에 양도한 사실" -/
  f3 : w.transfer = some 20040420
  /-- [s9] 원문: "원고가 1992. 10. 8. 기존주택(전용면적 94.91㎡)을 취득하여" -/
  f4 : w.acquired = some 19921008
  /-- [s9] 원문: "이 사건 분양권을 18억 5,000만 원에 양도한 사실" -/
  f5 : w.price = some 1850000000
  /-- [s9] 원문: "2001. 4. 28. 재건축 사업계획이 승인되자" -/
  f6 : w.approval = some 20010428

theorem holding (w : World) (hf : Findings w) : HighPrice w := by
  refine ⟨1850000000, hf.f5, Or.inl ⟨?_, ?_, by decide⟩⟩
  · simp [LawOn, hf.f1, hf.f3]
  · cases h : w.decreeBefore <;> simp [Off, h, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7837
    subject := .memberRight
    transfer := some 20040420
    acquired := some 19921008
    price := some 1850000000
    approval := some 20010428 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C2006Du16854
