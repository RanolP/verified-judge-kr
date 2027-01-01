import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 2016-01-28 선고 2015두37235 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-01-28_2015두37235.md` (sha256 `8fcc4bcb5f870a4b…`).
문장 대장: `docs/pit_onehouse/ledger/2015두37235.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2015Du37235

namespace I1

/-!
## 쟁점 2015두37235-1 — 옛 검증용(사후 검증)

법원의 결론: 1세대1주택이나 고가주택이어서 기준금액 초과분만 과세한다
[s16] 원문: "구 소득세법 시행령 제154조 제3항 본문에 의하여 그 전체를 주택으로 보아 개별주택가격을 적용하여 계산하여야 한다"

이 판결이 스스로 세운 법리로 증명함: whole_house_high_price
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2014. 1. 1. 법률 제12169호로 개정되기 전의 것) 제89조 제1항 제3호" -/
  f1 : w.lawBefore = some 12169
  /-- [m1] 원문: "구 소득세법 시행령(2014. 2. 21. 대통령령 제25193호로 개정되기 전의 것) 제154조 제3항" -/
  f2 : w.decreeBefore = some 25193
  /-- [s16] 원문: "2011. 2. 21. 소외인 등에게 이를 1,600,000,000원에 양도한 사실" -/
  f3 : w.transfer = some 20110221
  /-- [s16] 원문: "2011. 2. 21. 소외인 등에게 이를 1,600,000,000원에 양도한 사실" -/
  f4 : w.price = some 1600000000
  /-- [s16] 원문: "주택 부분의 실제 연면적이 상가 부분의 실제 연면적보다 넓은 사실" -/
  f5 : ∃ d o, w.dwellingArea = some d ∧ w.otherArea = some o ∧ o < d

theorem holding (w : World) (hf : Findings w) : WholeHouse w ∧ HighPrice w := by
  refine ⟨hf.f5, 1600000000, hf.f4, Or.inr (Or.inl ⟨?_, ?_, by decide⟩)⟩
  · simp [On, hf.f2, hf.f3]
  · simp [LawOff, hf.f1, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 12169
    decreeBefore := some 25193
    transfer := some 20110221
    price := some 1600000000
    dwellingArea := some 2
    otherArea := some 1 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C2015Du37235
