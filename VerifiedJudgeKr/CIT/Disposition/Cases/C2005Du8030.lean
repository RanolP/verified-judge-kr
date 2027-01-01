import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 2008-01-18 선고 2005두8030 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-01-18_2005두8030.md` (sha256 `2eb763684ca34a58…`).
문장 대장: `docs/cit67/ledger/2005두8030.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C2005Du8030

namespace I1

/-!
## 쟁점 2005두8030-1 — 보정용

법원의 결론: 처분(과세)을 적법하다고 보았다
[s21] 원문: "위와 같은 원심의 사실인정과 판단에 상고이유로 주장하는 바와 같은 채증법칙 위배 등의 위법이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s29] 원문: "당시 법인등기부상 대표이사인 원고에게" -/
  f1 : w.position = some .registeredRep

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "대표이사로서의 권한을 일정부분 실제로 행사" -/
  a1 : w.performed = some true

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ActiveRep w := by
  exact ⟨Or.inl hf.f1, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    position := some .registeredRep
    performed := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2005두8030-2 — 보정용

법원의 결론: 처분(과세)을 적법하다고 보았다
[s29] 원문: "이 사건 대표자 인정상여 처분 및 종합소득세 부과처분의 위법 여부와 상관이 없다고 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "법인세 과세표준을 추계조사·결정 방법에 의하여 산정한 후" -/
  f1 : w.estimated = some true
  /-- [s29] 원문: "당시 법인등기부상 대표이사인 원고에게" -/
  f2 : w.position = some .registeredRep
  /-- [s29] 원문: "원고에게 상여로 처분하였고" -/
  f3 : w.disposed = some .bonus
  /-- [s41] 원문: "법인등기부상 대표이사나 이사로 등재되지 아니한 자들로서 대표이사나 이사의 업무를 실제 행하였다고 볼 수 없어" -/
  f4 : w.repClaim1 = some ⟨false, some false⟩
  /-- [s44] 원문: "주주 겸 이사이나" -/
  f5 : w.repClaim2 = some ⟨true, none⟩

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s45] 원문: "경영을 사실상 지배하고 있는 경우’라고 볼 수 없어" -/
  a1 : ¬ w.claim2Controls

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Chargeable w ∧ ¬ ReplacedRep w := by
  refine ⟨Or.inl ⟨hf.f1, Or.inl hf.f2, hf.f3⟩, ?_⟩
  simp [ReplacedRep, RepClaim.officer, hf.f4, hf.f5, ha.a1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    estimated := some true
    position := some .registeredRep
    disposed := some .bonus
    repClaim1 := some ⟨false, some false⟩
    repClaim2 := some ⟨true, none⟩ }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Disposition.Cases.C2005Du8030
