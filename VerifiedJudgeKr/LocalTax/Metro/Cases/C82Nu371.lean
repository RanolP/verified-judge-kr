import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1983-07-26 선고 82누371 (등록세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-07-26_82누371.md` (sha256 `eb38e89d9758af5a…`).
문장 대장: `docs/metro13/ledger/82누371.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C82Nu371

namespace I1

/-!
## 쟁점 82누371-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s14] 원문: "위 지방세법의 규정에 의한 중과세의 대상이 된다고 판단하고 있는바 원심판결적시의 증거와 기록에 의하여 살펴보면 원심의 위 인정판단은 모두 정당하다고 인정되고"

**미증명** (no_facts): 이 사건 토지가 '직접 그 업무에 사용하기 위하여 취득'한 것(`ownUse`)이라고 판단한 구절이 판결문에 없다. 원심은 고정자산의 취득등기가 아니라 분양 목적의 일시적 등기라는 원고 주장을 '그 판시와 같은 이유로' 배척했다고만 소개되어 있고 그 이유는 적혀 있지 않다. 주장의 배척을 `ownUse` 판단으로 옮기지 않았다. 설립한 곳과 부동산 소재지를 말하는 인정사실 구절도 없어 `TriggerMet`·`PropOk`도 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [m2] 원문: "지방세법시행령(1979.12.31 대통령령 제9702호) 제102조 제2항" -/
  f3 : w.decreeAsOf = some 9702
  /-- [s14] 원문: "위 지방세법의 규정에 의한 중과세의 대상이 된다고 판단하고" -/
  f4 : w.basis = .metroCorp
  /-- [s14] 원문: "위 지방세법의 규정에 의한 중과세의 대상이 된다고 판단하고" -/
  f5 : w.tax = .registration
  /-- [s14] 원문: "원고 회사는 1980.5.27 이 사건 토지에 대하여 1979.4.9 매매를 원인으로 하여 서울특별시로부터 원고 명의로 소유권이전등기를 경료하고" -/
  f6 : w.regDate = some 19800527
  /-- [s14] 원문: "1978.11.21 설립된 법인으로서" -/
  f7 : w.eventKind = .establishment
  /-- [s14] 원문: "1978.11.21 설립된 법인으로서" -/
  f8 : w.eventDate = some 19781121

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "이 사건 소유권이전등기 및 보존등기는 원고 회사의 설립후 5년 이내에 취득한 부동산등기임이 명백하여" -/
  a1 : Within5y w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : OldRegime w ∧ Off w 11751 19850826 ∧ On w 8697 19770920 ∧ Within5y w := by
  have hreg : taxDate w = some 19800527 := by simp [taxDate, hf.f5, hf.f6]
  exact ⟨⟨hf.f4, hf.f5⟩, Or.inr ⟨19800527, hreg, by decide⟩, ⟨by simp [decreeHas, hf.f2], Or.inl ⟨19800527, hreg, by decide⟩⟩, ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeAsOf := some 9702
    regDate := some 19800527
    eventDate := some 19781121
    acqDate := some 19790409 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨by constructor <;> simp [model, World.base], ⟨⟨19781121, 19790409, rfl, rfl, by decide, by decide⟩⟩⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 82누371-2 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s14] 원문: "위 지방세법의 규정에 의한 중과세의 대상이 된다고 판단하고 있는바 원심판결적시의 증거와 기록에 의하여 살펴보면 원심의 위 인정판단은 모두 정당하다고 인정되고"

**미증명** (no_facts): 이 사건 건물이 '직접 그 업무에 사용하기 위하여 취득'한 것(`ownUse`)이라고 판단한 구절이 판결문에 없다. 원심은 고정자산의 취득등기가 아니라 분양 목적의 일시적 등기라는 원고 주장을 '그 판시와 같은 이유로' 배척했다고만 소개되어 있고 그 이유는 적혀 있지 않다. 주장의 배척을 `ownUse` 판단으로 옮기지 않았다. 설립한 곳과 부동산 소재지를 말하는 인정사실 구절도 없어 `TriggerMet`·`PropOk`도 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [m2] 원문: "지방세법시행령(1979.12.31 대통령령 제9702호) 제102조 제2항" -/
  f3 : w.decreeAsOf = some 9702
  /-- [s14] 원문: "위 지방세법의 규정에 의한 중과세의 대상이 된다고 판단하고" -/
  f4 : w.basis = .metroCorp
  /-- [s14] 원문: "위 지방세법의 규정에 의한 중과세의 대상이 된다고 판단하고" -/
  f5 : w.tax = .registration
  /-- [s14] 원문: "1980.9.25 이 사건 건물에 관하여 원고 명의로 소유권보존등기를 경료하였으며" -/
  f6 : w.regDate = some 19800925
  /-- [s14] 원문: "1978.11.21 설립된 법인으로서" -/
  f7 : w.eventKind = .establishment
  /-- [s14] 원문: "1978.11.21 설립된 법인으로서" -/
  f8 : w.eventDate = some 19781121

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "이 사건 소유권이전등기 및 보존등기는 원고 회사의 설립후 5년 이내에 취득한 부동산등기임이 명백하여" -/
  a1 : Within5y w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : OldRegime w ∧ Off w 11751 19850826 ∧ On w 8697 19770920 ∧ Within5y w := by
  have hreg : taxDate w = some 19800925 := by simp [taxDate, hf.f5, hf.f6]
  exact ⟨⟨hf.f4, hf.f5⟩, Or.inr ⟨19800925, hreg, by decide⟩, ⟨by simp [decreeHas, hf.f2], Or.inl ⟨19800925, hreg, by decide⟩⟩, ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeAsOf := some 9702
    regDate := some 19800925
    eventDate := some 19781121
    acqDate := some 19790409 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨by constructor <;> simp [model, World.base], ⟨⟨19781121, 19790409, rfl, rfl, by decide, by decide⟩⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.Metro.Cases.C82Nu371
