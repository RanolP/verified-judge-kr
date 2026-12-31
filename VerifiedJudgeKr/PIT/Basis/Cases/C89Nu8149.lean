import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1990-05-08 선고 89누8149 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-05-08_89누8149.md` (sha256 `e451b537f57da51f…`).
원심: 부산고등법원 1989-11-24 선고 88구1776, precedent-kr `세무/하급심/부산고등법원_1989-11-24_88구1776.md` (sha256 `6fbc5244e78899c4…`).
문장 대장: `docs/pit96/ledger/89누8149.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C89Nu8149

namespace I2

/-!
## 쟁점 89누8149-2 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s12] 원문: "원심이 같은 취지로 판시하여 이사건 부과처분은 위법한 것이라고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: item8_void
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [원심 부산고등법원 1989-11-24 선고 88구1776 · a30] 원문: "1987.8.28. 소외 이평호등에게 금260,000,000원에 양도하고, 별지1기재(6)부동산을 1985.8.20. 소외 김병철로부터 금20,000,000원에 취득하여 1987.7.20."
  상급심에서 파기·배척되지 않음: 과세처분의 내용은 다툼 없는 서증으로 인정되었고, 피고의 상고이유는 제8호의 효력에 관한 법리오해였다(s10~s12). 대법원은 원심의 결론을 정당하다고 했다. -/
  f1 : ∃ d, w.transferDate = some d ∧ 19870720 ≤ d ∧ d ≤ 19870828
  /-- [원심 부산고등법원 1989-11-24 선고 88구1776 · a36] 원문: "위(5)부동산(건물은 신축건물임, 이하같다)에 대하여는"
  상급심에서 파기·배척되지 않음: 과세처분의 내용은 다툼 없는 서증으로 인정되었고, 피고의 상고이유는 제8호의 효력에 관한 법리오해였다(s10~s12). 대법원은 원심의 결론을 정당하다고 했다. -/
  f2 : w.asset = .realty
  /-- [원심 부산고등법원 1989-11-24 선고 88구1776 · a36] 원문: "원고 최위식을 투기거래자로 인정하여 실지거래가액에 의한 양도소득세 및 방위세를 부과함에 있어"
  상급심에서 파기·배척되지 않음: 과세처분의 내용은 다툼 없는 서증으로 인정되었고, 피고의 상고이유는 제8호의 효력에 관한 법리오해였다(s10~s12). 대법원은 원심의 결론을 정당하다고 했다. -/
  f3 : w.assessed = .actual
  /-- [원심 부산고등법원 1989-11-24 선고 88구1776 · a36] 원문: "재산제세사무처리규정(국세청훈령 제980호) 제72조 제3항 제8호에 따른 투기억제에 관련된 세무조사와 공정과세위원회의 자문을 거쳐"
  상급심에서 파기·배척되지 않음: 과세처분의 내용은 다툼 없는 서증으로 인정되었고, 피고의 상고이유는 제8호의 효력에 관한 법리오해였다(s10~s12). 대법원은 원심의 결론을 정당하다고 했다. -/
  f4 : w.citedItem = some 8

theorem holding (w : World) (hf : Findings w) : CitedItemVoid w := by
  obtain ⟨d, hd, h1, h2⟩ := hf.f1
  exact ⟨⟨by simp only [LawHas, Has, hd]; omega, by simp only [LawLacks, Lacks, hd]; omega, Or.inl hf.f2⟩,
    by simp only [DecLacks, Lacks, hd]; omega, hf.f3, 8, hf.f4, .eight⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19870720
    assessed := .actual
    citedItem := some 8 }

theorem consistent : Findings model := by
  refine ⟨⟨19870720, by simp [model, World.base], by decide, by decide⟩, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Basis.Cases.C89Nu8149
