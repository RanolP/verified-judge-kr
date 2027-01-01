import VerifiedJudgeKr.LocalTax.Luxury.Rules

/-!
# 대법원 1993-04-27 선고 93누74 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-04-27_93누74.md` (sha256 `021031042774f109…`).
문장 대장: `docs/lux13/ledger/93누74.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Luxury.Cases.C93Nu74

namespace I1

/-!
## 쟁점 93누74-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s9] 원문: "무도유흥음식점에 해당하는 것이라고 본 원심의 판단은 정당한 것으로 수긍이 되고"

이 판결이 스스로 세운 법리로 증명함: dance_old
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.ruleBefore = none
  /-- [s8] 원문: "1990.10.16.부터 위 장소에서 영업을 함에 있어서" -/
  f3 : w.date = some 19901016
  /-- [s8] 원문: "이른바 "바"의 업태로 일반유흥접객업 허가를 받아" -/
  f4 : w.venue = .bar
  /-- [s9] 원문: "손님들로 하여금 무대 앞에 마련된 공간으로 나와서 춤을 출 수 있도록 하여 왔음을 인정할 수 있는바" -/
  f5 : w.danceSpace = true
  /-- [s8] 원문: "유리 등으로 구획된 방 13개를 설치한 사실" -/
  f6 : w.roomCount = some 13

theorem holding (w : World) (hf : Findings w) : VenueListed w := by
  refine Or.inr (Or.inl (.danceOld ⟨?_, ?_⟩ (Or.inr ⟨hf.f4, hf.f5⟩)))
  · simp [DecreeV, inForce, hf.f1, hf.f3]
  · simp [RuleV, inForce, hf.f2, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    date := some 19901016
    venue := .bar
    danceSpace := true
    roomCount := some 13 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 93누74-2 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s14] 원문: "취득세를 중과한 이 사건 과세처분이 적법한 것이라고 판단한 원심판결에 소론과 같이 법률을 오해한 위법이 있다고 볼 수 없으므로"

이 판결이 스스로 세운 법리로 증명함: dance_old, venue_land
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (12개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.ruleBefore = none
  /-- [s8] 원문: "1990.10.16.부터 위 장소에서 영업을 함에 있어서" -/
  f4 : w.date = some 19901016
  /-- [s8] 원문: "원고가 1990.8.30. 이 사건 부동산(대지 735㎡, 지상 7층 지하 2층 건물 4,076.11㎡)을 취득한 뒤" -/
  f5 : w.priorAcq = some 19900830
  /-- [s8] 원문: "피고가 위 "골드스타"를 지방세법 제112조 제2항 소정의 고급오락장으로 보아 취득세를 중과한 이 사건 과세처분" -/
  f6 : w.tax = .acquisition
  /-- [s8] 원문: "피고가 위 "골드스타"를 지방세법 제112조 제2항 소정의 고급오락장으로 보아 취득세를 중과한 이 사건 과세처분" -/
  f7 : w.ground = .entertainment
  /-- [s14] 원문: "피고가 위 영업장소용 건축물 전부(598.53㎡)와 그 부속토지(107.11㎡)에 관하여 취득세를 중과한" -/
  f8 : w.object = .building
  /-- [s8] 원문: "이른바 "바"의 업태로 일반유흥접객업 허가를 받아" -/
  f9 : w.venue = .bar
  /-- [s9] 원문: "손님들로 하여금 무대 앞에 마련된 공간으로 나와서 춤을 출 수 있도록 하여 왔음을 인정할 수 있는바" -/
  f10 : w.danceSpace = true
  /-- [s8] 원문: "1990.10.16.부터 위 장소에서 영업을 함에 있어서" -/
  f11 : w.operating = true
  /-- [s8] 원문: "이 사건 부동산(대지 735㎡, 지상 7층 지하 2층 건물 4,076.11㎡)" -/
  f12 : w.siteOfBuilding = true

theorem holding (w : World) (hf : Findings w) : (Recaptured w ∧ Recaptured { w with object := .land }) := by
  have hr : ∀ o, o = Obj.building ∨ o = Obj.land → Recaptured { w with object := o } := by
    intro o ho
    have hl : VenueListed { w with object := o } := by
      refine Or.inr (Or.inl (.danceOld ⟨?_, ?_⟩ (Or.inr ⟨hf.f9, hf.f10⟩)))
      · simp [DecreeV, inForce, hf.f2, hf.f4]
      · simp [RuleV, inForce, hf.f3, hf.f4]
    refine ⟨heavy_venue_intro _ hf.f7 hl (Or.inl hf.f11) (Or.inr (Or.inl hf.f12)) (Or.inl hf.f6), hf.f6, by simp [hf.f7], ?_, 19900830, 19901016, hf.f5, hf.f4, by decide, Or.inr ⟨?_, by decide⟩⟩
    · rcases ho with rfl | rfl <;> simp
    · simp [LawV, inForce, hf.f1, hf.f4]
  refine ⟨?_, hr _ (Or.inr rfl)⟩
  have h := hr _ (Or.inl rfl)
  rw [← hf.f8] at h
  exact h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    date := some 19901016
    priorAcq := some 19900830
    venue := .bar
    danceSpace := true
    operating := true
    siteOfBuilding := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.Luxury.Cases.C93Nu74
