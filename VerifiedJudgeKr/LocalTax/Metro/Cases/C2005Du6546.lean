import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 2006-12-22 선고 2005두6546 (등록세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-12-22_2005두6546.md` (sha256 `ea18b2825728477e…`).
문장 대장: `docs/metro13/ledger/2005두6546.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C2005Du6546

namespace I1

/-!
## 쟁점 2005두6546-1 — 보정용

법원의 결론: 중과하지 않는다
[s14] 원문: "이 사건 건물 및 대지에 관한 등기는 등록세 중과대상이 아니라고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: branch_registered
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 지방세법(2002. 12. 30. 법률 제6842호로 개정되기 전의 것) 제138조 제1항 제3호" -/
  f1 : w.lawBefore = some 6842
  /-- [s14] 원문: "등록세 중과대상의 요건으로서의 지점에 관한 법리오해" -/
  f2 : w.basis = .metroCorp
  /-- [s14] 원문: "이 사건 건물 및 대지에 관한 등기는 등록세 중과대상이 아니라고" -/
  f3 : w.tax = .registration
  /-- [s14] 원문: "원고가 이 사건 서울지점을 개설한 후 이 사건 건물 및 대지를 취득하였으나" -/
  f4 : w.eventKind = .branch
  /-- [s14] 원문: "위 서울지점이 사업자등록을 마쳤다고 볼 증거가 없다" -/
  f5 : w.branchRegistered = some false
  /-- [s16] 원문: "원고가 1999. 1. 5. 서울지점을 설치한 이후에도" -/
  f6 : w.eventDate = some 19990105
  /-- [s24] 원문: "서울 양천구 신정동 소재 이 사건 건물을 취득하고, 주택건축을 위한 부지로 같은 구 목동 소재 이 사건 대지를 취득하였을" -/
  f7 : w.propPlace = some .seoul

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "서울지점이 사업자등록을 마쳤다고 볼 증거가 없다는 이유로 서울지점이 ‘지점의 설치 이후의 부동산등기’에 있어서의 지점에 해당하지 아니하고" -/
  a1 : ¬ BranchOk w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Heavy w := by
  apply not_heavy_of_not_trigger w hf.f2
  simp only [TriggerMet, hf.f4]
  intro ⟨_, hb, _⟩
  exact ha.a1 hb

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6842
    eventKind := .branch
    branchRegistered := some false
    eventDate := some 19990105
    propPlace := some .seoul }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨by constructor <;> simp [model, World.base], ⟨fun h => h.1⟩⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2005두6546-2 — 보정용

법원의 결론: 중과하지 않는다
[s16] 원문: "원심의 사실인정과 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 지방세법(2002. 12. 30. 법률 제6842호로 개정되기 전의 것) 제138조 제1항 제3호" -/
  f1 : w.lawBefore = some 6842
  /-- [s17] 원문: "구 지방세법 제138조 제1항 제3호의" -/
  f2 : w.basis = .metroCorp
  /-- [s14] 원문: "이 사건 건물 및 대지에 관한 등기는 등록세 중과대상이 아니라고" -/
  f3 : w.tax = .registration
  /-- [s16] 원문: "원고의 본점이 1999. 1. 5. 서울지점 소재지로 전입되었다고" -/
  f4 : w.eventKind = .relocation
  /-- [s16] 원문: "원고의 본점이 1999. 1. 5. 서울지점 소재지로 전입되었다고 단정하기에 부족하다" -/
  f5 : w.moved = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "업무의 상당 부분이 서울지점에서 수행되었을 것으로 보인다는 사정만으로는 원고의 본점이 1999. 1. 5. 서울지점 소재지로 전입되었다고 단정하기에 부족하다" -/
  a1 : ¬ w.deFactoMove

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Heavy w := by
  apply not_heavy_of_not_trigger w hf.f2
  simp only [TriggerMet, hf.f4]
  intro ⟨_, hm⟩
  rcases hm with hm | hm
  · rw [hf.f5] at hm
    cases hm
  · exact ha.a1 hm

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6842
    eventKind := .relocation
    moved := some false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2005두6546-3 — 보정용

법원의 결론: 중과하지 않는다
[s26] 원문: "등록세 중과세 대상인 본점 전입에 따른 부동산등기에 해당하지 않는다고 판단한 것은 정당하고"

**미증명** (no_facts): 법원은 전입 이전 취득분에 "전입과 관련하여 취득" 요건(related)이 빠진다고 판단했다. 그런데 판결문에 부동산등기일과 본점 전입일이 없고 시행령에 개정 표기도 없어, 규칙에서 이 사건에 적용되는 시행령 버전(대통령령 제11399호 이후·제21498호 전)을 고를 수 없다. 그래서 관련성 대신 용도(officeUse, ownUse)를 요건으로 하는 다른 버전의 범위와 1977. 9. 19.까지의 "이후 등기" 범위를 배제하지 못한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [m5] 원문: "구 지방세법(2002. 12. 30. 법률 제6842호로 개정되기 전의 것) 제138조 제1항 제3호" -/
  f1 : w.lawBefore = some 6842
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s26] 원문: "구 지방세법 제138조 제1항 제3호 소정의 등록세 중과세 대상인 본점 전입에 따른 부동산등기" -/
  f4 : w.basis = .metroCorp
  /-- [s26] 원문: "등록세 중과세 대상인 본점 전입에 따른 부동산등기" -/
  f5 : w.tax = .registration
  /-- [s24] 원문: "원고의 본점 또한 이 사건 건물이나 대지가 아닌 서울 영등포구 여의도동 44-27 소재 건물로 전입한 사실" -/
  f6 : w.eventKind = .relocation
  /-- [s24] 원문: "원고의 본점 또한 이 사건 건물이나 대지가 아닌 서울 영등포구 여의도동 44-27 소재 건물로 전입한 사실" -/
  f7 : w.moved = some true
  /-- [s24] 원문: "서울 영등포구 여의도동 44-27 소재 건물로 전입한 사실" -/
  f8 : w.eventPlace = some .seoul
  /-- [s24] 원문: "서울 양천구 신정동 소재 이 사건 건물을 취득하고, 주택건축을 위한 부지로 같은 구 목동 소재 이 사건 대지를 취득하였을" -/
  f9 : w.propPlace = some .seoul

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s24] 원문: "이 사건 건물 및 대지의 등기와 원고의 본점 전입 사이에 관련성이 있다고 볼 수는 없다" -/
  a1 : ¬ w.related
  /-- [s24] 원문: "그 이후 원고의 본점 또한 이 사건 건물이나 대지가 아닌 서울 영등포구 여의도동 44-27 소재 건물로 전입한 사실" -/
  a2 : BeforeEvent w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Within5y w ∧ ¬ (OldRegime w ∧ OffB w 21498 20090521 ∧ OnB w 11399 19840406 ∧ w.related) := by
  refine ⟨?_, fun h => ha.a1 h.2.2.2⟩
  intro ⟨e, a, he, hq, h1, _⟩
  obtain ⟨e2, a2, he2, hq2, h2⟩ := ha.a2
  rw [he] at he2
  rw [hq] at hq2
  cases he2
  cases hq2
  exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h2 h1)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6842
    eventKind := .relocation
    moved := some true
    eventPlace := some .seoul
    propPlace := some .seoul
    eventDate := some 20030101
    acqDate := some 20000101 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨by constructor <;> simp [model, World.base], ⟨fun h => h, ⟨20030101, 20000101, rfl, rfl, by decide⟩⟩⟩

#assert_no_extra_axioms consistent

end I3

end VJK.LocalTax.Metro.Cases.C2005Du6546
