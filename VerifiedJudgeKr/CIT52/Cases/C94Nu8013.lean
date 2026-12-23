import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 1994-12-23 선고 94누8013 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1994-12-23_94누8013.md` (sha256 `d9c46721918e0dd1…`).
문장 대장: `docs/cit52/ledger/94누8013.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C94Nu8013

namespace I1

/-!
## 쟁점 94누8013-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s10] 원문: "채증법칙을 위배하거나 심리를 다하지 아니하여 사실을 오인함으로서 판결에 영향을 미친 위법을 저질렀다고 아니할 수 없다"

**미증명** (court_undetermined): 대법원은 분양계약서상 토지가액을 시가로 단정한 원심을 심리 미진으로 파기환송했다. 시가(비교가격 또는 감정가액)와 고가매입 여부, 경제적 합리성에 관한 이 법원의 결론이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s7] 원문: "매입한 사실" -/
  f3 : w.form = .purchase
  /-- [s7] 원문: "평방미터당 금 7,600,000원에 매입한 사실" -/
  f4 : w.price = 7600000
  /-- [s7] 원문: "원고 회사가 1990. 8. 27. 그 출자자이자 이사인 소외 1로부터" -/
  f5 : w.actDate = 19900827
  /-- [s7] 원문: "그 출자자이자 이사인 소외 1로부터" -/
  f6 : Tie.officerOrEmployee ∈ w.tiesFromTaxpayer
  /-- [s7] 원문: "그 출자자이자 이사인 소외 1로부터" -/
  f7 : ∃ h : Holding, Tie.shareholder h ∈ w.tiesFromTaxpayer

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Related w := by
  exact Or.inl ⟨.officerOrEmployee, hf.f6, by simp [TieQualifies]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := .purchase
    price := 7600000
    actDate := 19900827
    tiesFromTaxpayer := [.officerOrEmployee, .shareholder {}] }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, by simp [model, World.base], ⟨{}, by simp [model, World.base]⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C94Nu8013
