import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1997-11-11 선고 97누7899 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-11-11_97누7899.md` (sha256 `b3940e705aea22f5…`).
문장 대장: `docs/metro13/ledger/97누7899.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C97Nu7899

namespace I1

/-!
## 쟁점 97누7899-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s11] 원문: "중과대상 부동산등기를 사업장의 개설·이용 등과 관련된 고정자산으로서의 부동산 취득등기만으로 한정되고, 사업활동으로 발생되는 유동자산으로서의 부동산 취득등기는 제외되는 것이라고 해석할 수는 없고"

**미증명** (no_facts): `Heavy w`의 범위 요건(1985. 8. 26. 이후 `AfterScope`)에는 `related`(당해 법인과 관계되어 취득)가 필요한데, 이 판결은 '업무용·비업무용 또는 사업용·비사업용을 불문한 일체의 부동산등기'라고만 하고 관계 여부를 판단한 구절이 없다. 등기일도 문장만으로는 확정되지 않아 `On w 11751 19850826`을 날짜로 끌어내지 못했다. 설립 요건, 부동산 소재지, 5년 이내만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 지방세법(1993. 12. 27. 법률 제4611호로 개정되기 전의 것) 제131조" -/
  f1 : w.lawBefore = some 4611
  /-- [m13] 원문: "구 지방세법시행령(1994. 12. 23. 대통령령 제14447호로 개정되기 전의 것) 제101조 제1항 제5호" -/
  f2 : w.decreeBefore = some 14447
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [m4] 원문: "제138조 제1항 제3호" -/
  f4 : w.basis = .metroCorp
  /-- [s26] 원문: "이 사건 등록세 중과처분에 이르렀다는 것인바" -/
  f5 : w.tax = .registration
  /-- [s23] 원문: "원고 법인은 1989. 3. 3. 부산에서 설립되고" -/
  f6 : w.eventKind = .establishment
  /-- [s23] 원문: "원고 법인은 1989. 3. 3. 부산에서 설립되고" -/
  f7 : w.eventDate = some 19890303
  /-- [s23] 원문: "원고 법인은 1989. 3. 3. 부산에서 설립되고" -/
  f8 : w.eventPlace = some .busan
  /-- [s24] 원문: "부산 소재 이 사건 토지 8,457.5㎡" -/
  f9 : w.propPlace = some .busan
  /-- [s24] 원문: "1992. 3. 19. 공동주택(아파트)을 신축·분양하기 위하여 부산 소재 이 사건 토지 8,457.5㎡를 매수하여" -/
  f10 : w.acqDate = some 19920319

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : TriggerMet w ∧ PropOk w ∧ Within5y w := by
  refine ⟨?_, ⟨.busan, hf.f9, ?_, ?_⟩, ⟨19890303, 19920319, hf.f7, hf.f10, by decide, by decide⟩⟩
  · simp only [TriggerMet, hf.f6]
    refine ⟨.busan, hf.f8, ?_⟩
    show ¬ NewRegime w ∧ Off w 14753 19950821
    exact ⟨(fun h => by have h2 := h.2; rw [hf.f5] at h2; cases h2), Or.inl (by simp [decreeLacks, hf.f2])⟩
  · show ¬ NewRegime w ∧ Off w 14753 19950821
    exact ⟨(fun h => by have h2 := h.2; rw [hf.f5] at h2; cases h2), Or.inl (by simp [decreeLacks, hf.f2])⟩
  · exact fun h => by have h1 := h.1; rw [hf.f6] at h1; cases h1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4611
    decreeBefore := some 14447
    eventDate := some 19890303
    eventPlace := some .busan
    propPlace := some .busan
    acqDate := some 19920319 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 97누7899-2 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s26] 원문: "피고의 이 사건 중과처분은 앞서 본 법리에 따른 것으로 적법한 것이라고 할 것이다"

**미증명** (no_facts): `Heavy w`의 범위 요건(1985. 8. 26. 이후 `AfterScope`)에는 `related`(당해 법인과 관계되어 취득)가 필요한데 이 판결에는 관계 여부를 판단한 구절이 없다. 등기일도 문장만으로는 확정되지 않는다. 설립 요건, 부동산 소재지, 5년 이내, 중과 제외 업종 단서 불적용(주택건설사업의 비필수 복리시설은 주택건설용이 아니라는 이 판결의 법리와 인정사실)만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (12개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 지방세법(1993. 12. 27. 법률 제4611호로 개정되기 전의 것) 제131조" -/
  f1 : w.lawBefore = some 4611
  /-- [m13] 원문: "구 지방세법시행령(1994. 12. 23. 대통령령 제14447호로 개정되기 전의 것) 제101조 제1항 제5호" -/
  f2 : w.decreeBefore = some 14447
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [m4] 원문: "제138조 제1항 제3호" -/
  f4 : w.basis = .metroCorp
  /-- [s26] 원문: "이 사건 등록세 중과처분에 이르렀다는 것인바" -/
  f5 : w.tax = .registration
  /-- [s23] 원문: "원고 법인은 1989. 3. 3. 부산에서 설립되고" -/
  f6 : w.eventKind = .establishment
  /-- [s23] 원문: "원고 법인은 1989. 3. 3. 부산에서 설립되고" -/
  f7 : w.eventDate = some 19890303
  /-- [s23] 원문: "원고 법인은 1989. 3. 3. 부산에서 설립되고" -/
  f8 : w.eventPlace = some .busan
  /-- [s24] 원문: "부산 소재 이 사건 토지 8,457.5㎡를 매수하여 소유권이전등기를 경료한 후 공동주택 공사에 착수하여" -/
  f9 : w.propPlace = some .busan
  /-- [s24] 원문: "1993. 12. 28. 공동주택 280세대 31,146.695㎡, 구매시설·생활시설·교육연구시설·의료시설·근린생활시설 합계 4,887.22㎡를 완공하여" -/
  f10 : w.acqDate = some 19931228
  /-- [s24] 원문: "주택건설촉진법 제6조의 규정에 의하여 등록된 회사로서, 1992. 3. 19. 공동주택(아파트)을 신축·분양하기 위하여" -/
  f11 : w.housing = true
  /-- [s26] 원문: "구매시설 757.551㎡와 생활시설 313.856㎡를 제외한 나머지 부동산" -/
  f12 : w.optionalWelfare = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : TriggerMet w ∧ PropOk w ∧ Within5y w ∧ ¬ Exempt w := by
  refine ⟨?_, ⟨.busan, hf.f9, ?_, ?_⟩, ⟨19890303, 19931228, hf.f7, hf.f10, by decide, by decide⟩, not_exempt_of_outside_housing w ⟨by simp [decreeLacks, hf.f2], fun a ha => by rw [hf.f10] at ha; cases ha; decide, Or.inl (by simp [decreeLacks, hf.f2]), hf.f11, hf.f12⟩⟩
  · simp only [TriggerMet, hf.f6]
    refine ⟨.busan, hf.f8, ?_⟩
    show ¬ NewRegime w ∧ Off w 14753 19950821
    exact ⟨(fun h => by have h2 := h.2; rw [hf.f5] at h2; cases h2), Or.inl (by simp [decreeLacks, hf.f2])⟩
  · show ¬ NewRegime w ∧ Off w 14753 19950821
    exact ⟨(fun h => by have h2 := h.2; rw [hf.f5] at h2; cases h2), Or.inl (by simp [decreeLacks, hf.f2])⟩
  · exact fun h => by have h1 := h.1; rw [hf.f6] at h1; cases h1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4611
    decreeBefore := some 14447
    eventDate := some 19890303
    eventPlace := some .busan
    propPlace := some .busan
    acqDate := some 19931228
    housing := true
    optionalWelfare := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.Metro.Cases.C97Nu7899
