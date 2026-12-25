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
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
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

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "그에 대한 부과제척기간은 그 과세표준신고기한 다음날인 2007. 1. 26.부터 진행한다고 할 것이므로" -/
  a1 : StartsOn w 20070126

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Within w := by
  refine within_of_five w 20070126 ha.a1 hf.f3 (Or.inl hf.f2) ?_ (by decide) ?_ (Or.inl ?_) ?_
  · simp [IG, hf.f1]
  · simp [Plain, hf.f5]
  · rw [hf.f4]
    decide
  · rw [hf.f4]
    decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .vat
    assessed := 20080303
    filingDue := 20070125 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl⟩, ⟨?_⟩⟩
  exact startsOn_filing model 20070125 20070126 rfl (Or.inl rfl) (by simp [ReturnTax, model, World.base]) rfl (fun _ => rfl) rfl (by decide)

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Limitation.Cases.C2009Du19984
