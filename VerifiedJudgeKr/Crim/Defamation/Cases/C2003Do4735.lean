import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2006-04-27 선고 2003도4735 (업무방해·횡령·재물손괴·주택건설촉진법위반·명예훼손·근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_2006-04-27_2003도4735.md` (sha256 `7660d18a14f066df…`).
문장 대장: `docs/defamation/ledger/2003도4735.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2003Do4735

namespace I1

/-!
## 쟁점 2003도4735-1 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s32] 원문: "원심이 그 판시와 같은 이유로 피고인이 아파트 일부 주민들에게 보낸 문건의 내용이 객관적 사실에 합치되고, 그 문건을 보낸 동기가 아파트 주민들이 위탁관리계약 해지 여부에 관한 적정한 결정을 하기 위한 목적에서 비롯된 것이라고 인정하여 피고인의 행위가 위법성이 조각된다고 판단한 것은 정당한 것으로 수긍이 가고, 거기에 상고이유에서 주장하는 바와 같은 명예훼손죄의 위법성조각사유의 전제되는 사실에 대한 채증법칙 위배로 인한 사실오인이나 법리오해 등의 위법이 있다고 할 수 없다."

**미증명** (rule_gap): [판단만으로 닫힘] 위법성 조각은 '객관적 사실 합치'와 '동기의 공익성' 판단만으로 닫힌다. 일부 주민에게 보냈다는 것은 공연성 규칙의 값(특정 소수인지 다수인지)이 정해지지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s32] 원문: "아파트 일부 주민들에게 보낸 문건" -/
  f1 : w.medium = some .printed

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s32] 원문: "문건의 내용이 객관적 사실에 합치되고" -/
  a1 : w.mainPartTrue
  /-- [s32] 원문: "적정한 결정을 하기 위한 목적에서 비롯된 것" -/
  a2 : w.publicInterest

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    medium := some .printed
    mainPartTrue := True
    publicInterest := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2003Do4735
