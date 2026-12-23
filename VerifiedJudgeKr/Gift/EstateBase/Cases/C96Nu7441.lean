import VerifiedJudgeKr.Gift.EstateBase.Rules

/-!
# 대법원 1997-06-13 선고 96누7441 (상속세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-06-13_96누7441.md` (sha256 `2f1d23f9bab0541d…`).
문장 대장: `docs/inh13/ledger/96누7441.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.EstateBase.Cases.C96Nu7441

namespace I3

/-!
## 쟁점 96누7441-3 — hold-out(사후 검증)

법원의 결론: 그 항목에 관한 과세가액 산정이 적법하다(가산·산입이 정당하거나 공제 부인이 정당하다)
[s15] 원문: "제4조 제1항에 의하여 상속세 과세가액에 산입한 것은 옳고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "망 소외 2가 원고에게 증여한 재산" -/
  f1 : w.giftMade = true
  /-- [s12] 원문: "원고는 소외 1 등 5인과 함께 망 소외 2의 공동상속인이 되었는데" -/
  f2 : w.donee = some .heir
  /-- [s15] 원문: "상속세법(1990. 12. 31. 법률 제4283호로 개정되기 전의 것, 이하 같다) 제4조 제1항" -/
  f3 : w.lawBefore = some 4283
  /-- [s15] 원문: "상속개시 전 3년 이내에 망 소외 2가 원고에게 증여한 재산" -/
  f4 : w.giftTiming = .within 3

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "상속개시 전 3년 이내에 망 소외 2가 원고에게 증여한 재산을 상속세법(1990. 12. 31. 법률 제4283호로 개정되기 전의 것, 이하 같다) 제4조 제1항에 의하여" -/
  a1 : w.inStatutoryPeriod

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : GiftAdded w := by
  refine ⟨hf.f1, .heir, hf.f2, Or.inl ⟨?_, ha.a1⟩⟩
  simp [GiftOld0, verIn, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    giftMade := true
    donee := some .heir
    lawBefore := some 4283
    giftTiming := .within 3
    inStatutoryPeriod := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 96누7441-4 — hold-out(사후 검증)

법원의 결론: 그 항목 때문에 처분이 (적어도 일부) 위법하다(가산·산입할 수 없거나 공제하여야 한다)
[s19] 원문: "그 토지의 처분대금은 이 규정에 의하여 상속세 과세가액에 산입할 것이 아니라고 한 원심판단은 옳고"

이 판결이 스스로 세운 법리로 증명함: disposal_date
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "상속세법(1990. 12. 31. 법률 제4283호로 개정되기 전의 것, 이하 같다)" -/
  f1 : w.lawBefore = some 4283
  /-- [s19] 원문: "토지의 매매계약일" -/
  f2 : w.source = .disposal
  /-- [s19] 원문: "토지의 매매계약일은 상속개시일로부터 1년 이전이어서" -/
  f3 : w.actTiming = .before 1

theorem holding (w : World) (hf : Findings w) : ¬ Presumed w := by
  apply not_presumed_of_not_threshold
  intro h
  simp [ThresholdMet, Old0, Old1, Act97, Act2000, verIn, ActWithin, hf.f1, hf.f3] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4283
    source := .disposal
    actTiming := .before 1 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.Gift.EstateBase.Cases.C96Nu7441
