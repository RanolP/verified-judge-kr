import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2011-07-28 선고 2009두19984 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-07-28_2009두19984.md` (sha256 `13e20e4903138ce5…`).
문장 대장: `docs/nts26/ledger/2009두19984.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2009Du19984

namespace I1

/-!
## 쟁점 2009두19984-1 — 보정용

법원의 결론: 부과제척기간 안의 처분이다(쟁송 특례에 따른 처분 포함)
[s13] 원문: "2008. 3. 3. 이루어진 이 사건 처분은 부과제척기간이 경과한 후의 것이라고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: amended_invoice_period
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고에게 2006년 제2기 부가가치세 130,814,790원을 부과하는 이 사건 처분을 한 사실" -/
  f1 : w.tax = .vat
  /-- [s10] 원문: "2006년 제2기 부가가치세 130,814,790원을 부과하는 이 사건 처분" -/
  f2 : w.levy = .principal
  /-- [s10] 원문: "원고는 2006년 제2기 부가가치세 신고 시 그에 대응하는 같은 금액의 매입세액을 전체 매입세액공제액에서 차감하지 아니하자" -/
  f3 : w.liable = .taxpayer
  /-- [s13] 원문: "2008. 3. 3. 이루어진 이 사건 처분" -/
  f4 : w.assessed = 20080303
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.regime = none
  /-- [s13] 원문: "도로개설비용 분담금을 감액하는 내용의 이 사건 조정결정이 확정됨에 따라 원고가 2006. 7. 18. 현대산업으로부터 이를 반영한 이 사건 수정세금계산서를 교부받았다면, 이 사건 수정세금계산서의 교부에 따른 부가가치세 130,814,790원은" -/
  f6 : w.amendedInvoiceOn = some 20060718
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.startShift = none

theorem holding (w : World) (hf : Findings w) : Within w := by
  have hs : StartsOn w (nextDay (vatDueOn w 2006 .second)) := .amended 20060718 hf.f3 (Or.inl hf.f2) hf.f1 hf.f7 hf.f6
  obtain ⟨hlo, hhi⟩ := vatStart_between w 2006 .second 20070126 20070209 (by decide)
  refine within_of_five w _ hs hf.f3 (Or.inl hf.f2) ?_ (Nat.le_trans (by decide) hlo) ?_ (Or.inl ?_) ?_
  · simp [IG, hf.f1]
  · simp [Plain, hf.f5]
  · rw [hf.f4]
    decide
  · rw [hf.f4]
    exact Nat.lt_of_lt_of_le (by decide : 20080303 < 20070126 + 50000) (Nat.add_le_add_right hlo _)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .vat
    assessed := 20080303
    amendedInvoiceOn := some 20060718 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Limitation.Cases.C2009Du19984
