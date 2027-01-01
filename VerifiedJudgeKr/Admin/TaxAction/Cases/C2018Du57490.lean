import VerifiedJudgeKr.Admin.TaxAction.Rules

/-!
# 대법원 2020-04-09 선고 2018두57490 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2020-04-09_2018두57490.md` (sha256 `8fc44a63c7609fbd…`).
문장 대장: `docs/adm19/ledger/2018두57490.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.TaxAction.Ledger.Cases.C2018Du57490

namespace I1

/-!
## 쟁점 2018두57490-1 — 검증용(사후 검증)

법원의 결론: 대상이 될 수 없어 소가 부적법하다
[s29] 원문: "이미 소멸하고 없는 처분에 관하여 과거의 법률관계의 효력을 다투는 취지의 무효확인이나 취소를 구하는 것으로서 소의 이익이 없어 부적법하다"

이 판결이 스스로 세운 법리로 증명함: cancelled_gone
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "2005년 법인세 중 5,884,163,742원을 직권으로 취소" -/
  f1 : w.cancelledByOffice = some 5884163742
  /-- [s29] 원문: "위와 같이 취소된 부분에 대하여 무효확인이나 취소를 구하는 부분" -/
  f2 : w.claimsCancelled = some true

theorem holding (w : World) (hf : Findings w) : CancelledPartBarred w := by
  exact ⟨hf.f2, 5884163742, hf.f1, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cancelledByOffice := some 5884163742
    claimsCancelled := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2018두57490-2 — 검증용(사후 검증)

법원의 결론: 대상이 될 수 없어 소가 부적법하다
[s42] 원문: "2,163,309,945원 부분은 존재하지 아니하는 처분에 관한 것이거나 이미 불가쟁력이 발생하여 확정된 세액의 취소를 구하는 것으로 부적법하다"

이 판결이 스스로 세운 법리로 증명함: excess_over_net
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s39] 원문: "3차 경정처분으로 인한 법인세 증액분에 대하여 경정처분일인 2010. 12. 15.부터 90일 이내에 이의신청, 심사청구 등 전심절차를 거치지 않았다" -/
  f1 : w.priorUnappealed = some true
  /-- [s38] 원문: "2012. 3. 2.자 2006년 법인세 부과처분" -/
  f2 : w.second.date = some 20120302
  /-- [s38] 원문: "2,431,933,071원의 증액경정처분" -/
  f3 : w.itemIncrease = some 2431933071
  /-- [s38] 원문: "2,163,309,945원의 감액경정처분" -/
  f4 : w.itemDecrease = some 2163309945
  /-- [s40] 원문: "2006년 법인세 본세 부과처분 2,431,933,071원" -/
  f5 : w.claimed = some 2431933071

theorem holding (w : World) (hf : Findings w) : ExcessOverNetBarred w := by
  exact ⟨hf.f1, 20120302, 2431933071, 2431933071, hf.f2, by decide, hf.f3, 2163309945, hf.f4, by decide, hf.f5, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priorUnappealed := some true
    itemIncrease := some 2431933071
    itemDecrease := some 2163309945
    claimed := some 2431933071
    second := { date := some 20120302 } }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2018두57490-3 — 검증용(사후 검증)

법원의 결론: 그 행위(부분)는 항고소송의 대상이 된다
[s41] 원문: "그 부과처분에 의하여 증액된 268,623,126원의 한도 내에서만 그 취소를 구할 수 있다"

이 판결이 스스로 세운 법리로 증명함: excess_over_net
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s41] 원문: "2012. 3. 2.자 2006년 법인세 부과처분에 대하여는" -/
  f1 : w.act = some (.determination .second)
  /-- [s24] 원문: "납세고지서에 구체적인 가산세의 내역과 산출근거를 적시하지 아니하는 하자가 있다는 이유로 2006년 법인세 부과처분 중 가산세" -/
  f2 : w.second.noticed = some true
  /-- [s38] 원문: "2,431,933,071원의 증액경정처분" -/
  f3 : w.itemIncrease = some 2431933071
  /-- [s38] 원문: "2,163,309,945원의 감액경정처분" -/
  f4 : w.itemDecrease = some 2163309945
  /-- [s39] 원문: "3차 경정처분으로 인한 법인세 증액분에 대하여 경정처분일인 2010. 12. 15.부터 90일 이내에 이의신청, 심사청구 등 전심절차를 거치지 않았다" -/
  f5 : w.priorUnappealed = some true
  /-- [s38] 원문: "2012. 3. 2.자 2006년 법인세 부과처분" -/
  f6 : w.second.date = some 20120302
  /-- [s40] 원문: "2006년 법인세 본세 부과처분 2,431,933,071원" -/
  f7 : w.claimed = some 2431933071

theorem holding (w : World) (hf : Findings w) : NetIncreaseReviewable w ∧ ExcessOverNetBarred w := by
  exact ⟨⟨hf.f1, hf.f2, 2431933071, 2163309945, hf.f3, hf.f4, by decide⟩,
    hf.f5, 20120302, 2431933071, 2431933071, hf.f6, by decide, hf.f3, 2163309945, hf.f4, by decide, hf.f7, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some (.determination .second)
    second := { noticed := some true, date := some 20120302 }
    itemIncrease := some 2431933071
    itemDecrease := some 2163309945
    priorUnappealed := some true
    claimed := some 2431933071 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2018두57490-4 — 검증용(사후 검증)

법원의 결론: 대상이 될 수 없어 소가 부적법하다
[s48] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (no_facts): s47-s48은 원심의 결론(존재하지 않는 처분이자 불가쟁력이 생긴 세액)을 수긍할 뿐이다. 빠진 사실: 2012. 3. 2.자 가산세 가운데 앞선 경정분과 새 증액분의 금액, 앞선 가산세 부과에 대한 불복 여부. 결론 문장을 전제로 받으면 순환이다.
-/

end I4

end VJK.Admin.TaxAction.Ledger.Cases.C2018Du57490
