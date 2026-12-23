import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 2014-04-10 선고 2012두20984 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-04-10_2012두20984.md` (sha256 `6901d6bd8ac4d88e…`).
문장 대장: `docs/metro13/ledger/2012두20984.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C2012Du20984

namespace I1

/-!
## 쟁점 2012두20984-1 — 보정용

법원의 결론: 중과한다(중과 처분이 적법하다)
[s12] 원문: "이 사건 사무실 부분에 관한 등기는 구 지방세법 제138조 제1항 제3호, 구 지방세법 시행령 제102조 제2항 전문에 따른 등록세 중과대상으로 보는 것이 타당하나"

**미증명** (no_facts): Scope w(전입에 따른 부동산등기: BeforeScope)에는 취득이 전입 이전이라는 것(BeforeEvent w: 전입일과 취득일)이 필요한데, 판결문에는 본점을 사실상 이전한 날과 취득일이 없다('이 사건 사업시설을 취득하면서 … 사실상 이전하여'라고만 했고, 2009. 9. 18.은 사용승인일로만 적혀 있다). '전입 이전에 취득'은 과세관청이 본 내용에만 나온다. 전입 이후분(AfterScope)에 필요한 5년 이내·관계 요건 구절도 없다. 전입(TriggerMet), 부동산 소재지(PropOk), 본점 용도 직접 사용(officeUse)까지만 옮겼다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2010. 3. 31. 법률 제10221호로 전부 개정되기 전의 것) 제138조 제1항 제3호" -/
  f1 : w.lawBefore = some 10221
  /-- [m1] 원문: "구 지방세법 시행령(2010. 9. 20. 대통령령 제22395호로 전부 개정되기 전의 것) 제102조 제2항" -/
  f2 : w.decreeBefore = some 22395
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s12] 원문: "위 등기에 관하여 구 지방세법 제138조 제1항의 중과세율을 적용하여 산출한 세액에서 이미 납부한 세액을 차감한 등록세 952,536,240원" -/
  f4 : w.tax = .registration
  /-- [s12] 원문: "구 지방세법 시행령 제102조 제2항 전문에서 규정한 ‘법인이 대도시 내로의 본점의 전입 이전에 그 본점의 용도로 직접 사용하기 위하여 취득하는 부동산등기’에 해당한다고 보아" -/
  f5 : w.basis = .metroCorp
  /-- [s12] 원문: "구 지방세법 시행령 제102조 제2항 전문에서 규정한 ‘법인이 대도시 내로의 본점의 전입 이전에 그 본점의 용도로 직접 사용하기 위하여 취득하는 부동산등기’에 해당한다고 보아" -/
  f6 : w.eventKind = .relocation
  /-- [s12] 원문: "2009. 10. 6. 이 사건 사업시설에 대한 소유권보존등기를 마쳤으며" -/
  f7 : w.regDate = some 20091006
  /-- [s12] 원문: "대도시에 속하는 성남시 내로 본점을 전입하면서" -/
  f8 : w.eventPlace = some .capital
  /-- [s12] 원문: "성남시 내에 있는 이 사건 커뮤니티시설 및 요양시설" -/
  f9 : w.propPlace = some .capital

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "그 본점을 법인등기부상 소재지인 용인시 수지구 (주소 생략)에서 성남시 내에 있는 이 사건 커뮤니티시설 및 요양시설 가운데 일부인 이 사건 사무실로 사실상 이전하여 그곳에서 본점 업무를 수행하였다" -/
  a1 : w.deFactoMove
  /-- [s12] 원문: "원고가 대도시에 속하는 성남시 내로 본점을 전입하면서" -/
  a2 : RouteOk w
  /-- [s12] 원문: "본점의 직접적 용도인 그 사무소로 사용하기 위하여 취득한 이 사건 사무실 부분" -/
  a3 : w.officeUse

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : TriggerMet w ∧ PropOk w := by
  refine ⟨?_, ⟨.capital, hf.f9, Or.inr ⟨?_, Or.inl ⟨20091006, ?_, by decide⟩⟩, ?_⟩⟩
  · simp only [TriggerMet, hf.f6]
    exact ⟨ha.a2, Or.inr ha.a1⟩
  · simp [decreeHas, hf.f2]
  · simp [taxDate, hf.f4, hf.f7]
  · intro h
    have h2 := h.2.2
    rw [hf.f8] at h2
    cases h2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 10221
    decreeBefore := some 22395
    eventKind := .relocation
    regDate := some 20091006
    eventPlace := some .capital
    fromPlace := some .outside
    propPlace := some .capital
    deFactoMove := True
    officeUse := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨by constructor <;> simp [model, World.base], ⟨by simp [model, World.base], ⟨.outside, .capital, rfl, rfl, Or.inr ⟨by simp [decreeHas, model, World.base], Or.inl ⟨20091006, by simp [taxDate, model, World.base], by decide⟩⟩, Or.inl ⟨Or.inl (fun h => h), Or.inl (by decide)⟩⟩, by simp [model, World.base]⟩⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2012두20984-2 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s15] 원문: "원고가 인적·물적 설비를 갖추어 본점의 사업인 노인복지시설사업에 사용하기 위하여 취득한 곳이 있는지를 심리하여 판시 제1처분의 위법 여부 및 그 범위를 판단하였어야 한다"

**미증명** (court_undetermined): 대법원은 사무실 부분을 뺀 나머지 부분이 중과대상에 해당한다고 볼 여지가 크다고만 하고(s14), 본점의 사업에 사용하기 위하여 취득한 곳이 있는지를 심리하지 않았다는 이유로 원심판결 중 제1처분 부분을 파기환송했다(s15-s16). 나머지 부분이 중과대상이 아니라는 원심 판단은 파기되어 전제로 쓸 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2010. 3. 31. 법률 제10221호로 전부 개정되기 전의 것) 제138조 제1항 제3호" -/
  f1 : w.lawBefore = some 10221
  /-- [m1] 원문: "구 지방세법 시행령(2010. 9. 20. 대통령령 제22395호로 전부 개정되기 전의 것) 제102조 제2항" -/
  f2 : w.decreeBefore = some 22395
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s12] 원문: "위 등기에 관하여 구 지방세법 제138조 제1항의 중과세율을 적용하여 산출한 세액에서 이미 납부한 세액을 차감한 등록세 952,536,240원" -/
  f4 : w.tax = .registration
  /-- [s12] 원문: "구 지방세법 시행령 제102조 제2항 전문에서 규정한 ‘법인이 대도시 내로의 본점의 전입 이전에 그 본점의 용도로 직접 사용하기 위하여 취득하는 부동산등기’에 해당한다고 보아" -/
  f5 : w.basis = .metroCorp
  /-- [s12] 원문: "구 지방세법 시행령 제102조 제2항 전문에서 규정한 ‘법인이 대도시 내로의 본점의 전입 이전에 그 본점의 용도로 직접 사용하기 위하여 취득하는 부동산등기’에 해당한다고 보아" -/
  f6 : w.eventKind = .relocation
  /-- [s12] 원문: "2009. 10. 6. 이 사건 사업시설에 대한 소유권보존등기를 마쳤으며" -/
  f7 : w.regDate = some 20091006
  /-- [s12] 원문: "대도시에 속하는 성남시 내로 본점을 전입하면서" -/
  f8 : w.eventPlace = some .capital
  /-- [s12] 원문: "성남시 내에 있는 이 사건 커뮤니티시설 및 요양시설" -/
  f9 : w.propPlace = some .capital

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "그 본점을 법인등기부상 소재지인 용인시 수지구 (주소 생략)에서 성남시 내에 있는 이 사건 커뮤니티시설 및 요양시설 가운데 일부인 이 사건 사무실로 사실상 이전하여 그곳에서 본점 업무를 수행하였다" -/
  a1 : w.deFactoMove
  /-- [s12] 원문: "원고가 대도시에 속하는 성남시 내로 본점을 전입하면서" -/
  a2 : RouteOk w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : TriggerMet w ∧ PropOk w := by
  refine ⟨?_, ⟨.capital, hf.f9, Or.inr ⟨?_, Or.inl ⟨20091006, ?_, by decide⟩⟩, ?_⟩⟩
  · simp only [TriggerMet, hf.f6]
    exact ⟨ha.a2, Or.inr ha.a1⟩
  · simp [decreeHas, hf.f2]
  · simp [taxDate, hf.f4, hf.f7]
  · intro h
    have h2 := h.2.2
    rw [hf.f8] at h2
    cases h2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 10221
    decreeBefore := some 22395
    eventKind := .relocation
    regDate := some 20091006
    eventPlace := some .capital
    fromPlace := some .outside
    propPlace := some .capital
    deFactoMove := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨by constructor <;> simp [model, World.base], ⟨by simp [model, World.base], ⟨.outside, .capital, rfl, rfl, Or.inr ⟨by simp [decreeHas, model, World.base], Or.inl ⟨20091006, by simp [taxDate, model, World.base], by decide⟩⟩, Or.inl ⟨Or.inl (fun h => h), Or.inl (by decide)⟩⟩⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.Metro.Cases.C2012Du20984
