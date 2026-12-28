import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2001-11-13 선고 2001도3531 (특정경제범죄가중처벌등에관한법률위반(배임)·업무상횡령·업무상배임·신용협동조합법위반)

원문: precedent-kr `형사/대법원/대법원_2001-11-13_2001도3531.md` (sha256 `11b93da9c7aba9c1…`).
문장 대장: `docs/agg3/ledger/2001도3531.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2001Do3531

namespace I1

/-!
## 쟁점 2001도3531-1 — 보정용

법원의 결론: 가중처벌 조항에 해당하지 않는다
[s13] 원문: "특정경제범죄가중처벌등에관한법률위반(배임)죄에 있어서 재산상 손해액에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있고"

**미증명** (rule_gap): 순환: 이익의 가액을 구체적으로 산정할 수 있는지가 상고이유로 다툰 점이고 s12의 "그 액수를 구체적으로 산정할 수 없는 것"은 그에 대한 법원의 평가이므로 unascertainable을 전제로 받지 않았다. 규칙에는 매입으로 건물의 완전한 소유권을 취득한 대신 유동성 장애만 생겼다는 사실에서 산정 불능을 끌어내는 길이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "특정경제범죄가중처벌등에관한법률위반(배임)죄로 의율 처단한 제1심을 유지하고" -/
  f1 : w.law = .property
  /-- [s10] 원문: "업무상 배임행위에 해당한다고 판단하였는바" -/
  f2 : w.base = some .breach
  /-- [s10] 원문: "1994. 8. 1. 및 1996. 3. 30. 각 매입한 사실을 인정하고" -/
  f3 : w.endedOn = some 19940801
  /-- [s4] 원문: "2001. 6. 22. 선고" -/
  f4 : w.lowerOn = some 20010622
  /-- [s10] 원문: "조합에 대한 배임의 범의를 가지고 한" -/
  f5 : w.victimsDiffer = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "원심의 사실인정과 판단은 정당하고" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : (w.exhaustive = false ∧ w.unascertainable) → Excluded w := by
  intro h
  exact ⟨by intro hl; simp [hf.f1] at hl, Or.inr (Or.inr (Or.inl h))⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .breach
    lowerOn := some 20010622
    endedOn := some 19940801
    victimsDiffer := some false
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2001도3531-2 — 보정용

법원의 결론: 가중처벌 조항에 해당하지 않는다
[s13] 원문: "특정경제범죄가중처벌등에관한법률위반(배임)죄에 있어서 재산상 손해액에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있고"

**미증명** (rule_gap): 순환: 이익의 가액을 구체적으로 산정할 수 있는지가 상고이유로 다툰 점이고 s12의 "그 액수를 구체적으로 산정할 수 없는 것"은 그에 대한 법원의 평가이므로 unascertainable을 전제로 받지 않았다. 규칙에는 매입으로 건물의 완전한 소유권을 취득한 대신 유동성 장애만 생겼다는 사실에서 산정 불능을 끌어내는 길이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "특정경제범죄가중처벌등에관한법률위반(배임)죄로 의율 처단한 제1심을 유지하고" -/
  f1 : w.law = .property
  /-- [s10] 원문: "업무상 배임행위에 해당한다고 판단하였는바" -/
  f2 : w.base = some .breach
  /-- [s10] 원문: "1996. 3. 30. 각 매입한 사실을 인정하고" -/
  f3 : w.endedOn = some 19960330
  /-- [s4] 원문: "2001. 6. 22. 선고" -/
  f4 : w.lowerOn = some 20010622
  /-- [s10] 원문: "조합에 대한 배임의 범의를 가지고 한" -/
  f5 : w.victimsDiffer = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "원심의 사실인정과 판단은 정당하고" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : (w.exhaustive = false ∧ w.unascertainable) → Excluded w := by
  intro h
  exact ⟨by intro hl; simp [hf.f1] at hl, Or.inr (Or.inr (Or.inl h))⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .breach
    lowerOn := some 20010622
    endedOn := some 19960330
    victimsDiffer := some false
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.AmountTier.Cases.C2001Do3531
