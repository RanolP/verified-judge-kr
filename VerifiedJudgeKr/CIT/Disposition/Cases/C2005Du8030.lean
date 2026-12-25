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

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s29] 원문: "당시 법인등기부상 대표이사인 원고에게" -/
  f1 : w.position = some .registeredRep
  /-- [s17] 원문: "대표이사로서의 권한을 일정부분 실제로 행사" -/
  f2 : w.performed = some true

theorem holding (w : World) (hf : Findings w) : ActiveRep w := by
  exact ⟨Or.inl hf.f1, hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    position := some .registeredRep
    performed := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2005두8030-2 — 보정용

법원의 결론: 처분(과세)을 적법하다고 보았다
[s29] 원문: "이 사건 대표자 인정상여 처분 및 종합소득세 부과처분의 위법 여부와 상관이 없다고 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "법인세 과세표준을 추계조사·결정 방법에 의하여 산정한 후" -/
  f1 : w.estimated = some true
  /-- [s29] 원문: "당시 법인등기부상 대표이사인 원고에게" -/
  f2 : w.position = some .registeredRep
  /-- [s29] 원문: "원고에게 상여로 처분하였고" -/
  f3 : w.disposed = some .bonus

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s41] 원문: "위 특례규정 소정의 ‘주주 등인 임원’이 아니라고 할 것이고" -/
  a1 : ¬ w.otherDeemedRep
  /-- [s45] 원문: "위 특례규정 소정의 인정상여 처분의 상대방이 되는 대표자에 해당되지 아니한다" -/
  a2 : ¬ w.otherDeemedRep

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Chargeable w ∧ ¬ ReplacedRep w := by
  refine ⟨?_, fun h => ha.a1 h.2⟩
  exact Or.inl ⟨hf.f1, Or.inl hf.f2, hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    estimated := some true
    position := some .registeredRep
    disposed := some .bonus }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Disposition.Cases.C2005Du8030
