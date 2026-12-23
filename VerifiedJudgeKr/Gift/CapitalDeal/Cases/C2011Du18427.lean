import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2013-10-31 선고 2011두18427 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-10-31_2011두18427.md` (sha256 `dc5033a18b1431aa…`).
문장 대장: `docs/gift38/ledger/2011두18427.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2011Du18427

namespace I1

/-!
## 쟁점 2011두18427-1 — 보정용

법원의 결론: 과세요건을 갖추지 못했거나 제외 규정에 해당한다(처분 위법)
[s18] 원문: "그 3억 원에 미달하는 합병당사법인의 대주주 합병차익에 대하여 증여세를 과세할 수 없다고 할 것이다"

**미증명** (no_facts): 시행령 제28조 제3항은 30% 이상(제1호) 또는 3억 원 이상(제2호)을 요건으로 하는데, 소외 3 회사 부분의 1주당 차액 비율이 30%에 못 미친다는 구절이 판결문에 없다(법원은 제2호의 3억 원 기준만 판단했다). 그래서 기준 미달 전체(¬ Taxable w)는 끌어낼 수 없다. 합병당사법인별 대주주 합병차익 226,417,737원이 3억 원 기준에 못 미친다는 점만 부분 증명했다. 대법원은 이 부분을 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2003. 12. 30. 법률 제7010호로 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 7010
  /-- [m1] 원문: "구 상속세 및 증여세법 시행령(2003. 12. 30. 대통령령 제18177호로 개정되기 전의 것) 제28조 제3항" -/
  f2 : w.decreeBefore = some 18177
  /-- [s13] 원문: "시행령 제28조 제3항 제2호가 규정한 증여세 과세요건" -/
  f3 : w.basis = .merger
  /-- [s9] 원문: "각 건자재 사업부문(이하 ‘이 사건 각 분할사업부문’이라 한다)을 분할합병(이하 ‘이 사건 분할합병’이라 한다)한 사실" -/
  f4 : w.deal = .merger
  /-- [s13] 원문: "소외 3 회사의 대주주로서 226,417,737원 상당의 합병 평가차익" -/
  f5 : w.gain = some 226417737

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ ∃ g, w.gain = some g ∧ 300000000 ≤ g := by
  have _ := hf.f1
  have _ := hf.f2
  have _ := hf.f3
  have _ := hf.f4
  intro ⟨g, hg, h⟩
  rw [hf.f5] at hg
  cases hg
  omega

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7010
    decreeBefore := some 18177
    basis := .merger
    deal := .merger
    gain := some 226417737 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2011두18427-2 — 보정용

법원의 결론: 처분 근거 규정의 과세요건을 갖췄다(처분 적법)
[s26] 원문: "위와 같은 원심의 판단에 분할사업부문의 순자산가액 산정에 관한 법리 및 가산세 부과를 면제할 정당한 사유에 관한 법리를 오해한 위법이 없다"

**미증명** (no_facts): 이 사건 3사가 시행령 제28조 제1항의 특수관계에 있는 법인이라는 사실이나 판단을 말하는 구절이 판결문에 없다(s8은 법령 내용이다). 그래서 Related w가 없어 Taxable w를 끌어낼 수 없다. 법원이 이 쟁점에서 판단한 것은 분할사업부문의 순자산가액 평가 방법인데, 평가 방법은 이 영역 규칙에 없다(docs/inh60 영역). 규정 시행 시기, 거래 형식, 대주주, 3억 원 기준 충족만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2003. 12. 30. 법률 제7010호로 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 7010
  /-- [m1] 원문: "구 상속세 및 증여세법 시행령(2003. 12. 30. 대통령령 제18177호로 개정되기 전의 것) 제28조 제3항" -/
  f2 : w.decreeBefore = some 18177
  /-- [s13] 원문: "시행령 제28조 제3항 제2호가 규정한 증여세 과세요건" -/
  f3 : w.basis = .merger
  /-- [s9] 원문: "각 건자재 사업부문(이하 ‘이 사건 각 분할사업부문’이라 한다)을 분할합병(이하 ‘이 사건 분할합병’이라 한다)한 사실" -/
  f4 : w.deal = .merger
  /-- [s13] 원문: "소외 1 회사의 대주주로서 1,121,652,766원 상당의 합병 평가차익" -/
  f5 : w.gain = some 1121652766

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "이 사건 3사의 대주주였던 원고" -/
  a1 : Major w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : InForce .merger w ∧ Fits .merger w ∧ Major w ∧ AmountOrRatio w 300000000 := by
  have _ := hf.f2
  have _ := hf.f3
  refine ⟨?_, hf.f4, ha.a1, Or.inl ⟨_, hf.f5, by decide⟩⟩
  simp [InForce, lawOn, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7010
    decreeBefore := some 18177
    basis := .merger
    deal := .merger
    gain := some 1121652766
    holderPermille := some 10 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl⟩, ⟨?_⟩⟩
  exact Or.inl ⟨10, rfl, by decide⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.CapitalDeal.Cases.C2011Du18427
