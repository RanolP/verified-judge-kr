import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 1993-05-25 선고 91누9893 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-05-25_91누9893.md` (sha256 `e7e1bbd4bb605d1c…`).
문장 대장: `docs/nts15/ledger/91누9893.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C91Nu9893

namespace I1

/-!
## 쟁점 91누9893-1 — hold-out(사후 검증)

법원의 결론: 원칙 위반이 아니다
[s15] 원문: "공적인 견해를 표명하였다고 볼 수 없을 뿐만 아니라"

**미증명** (other): [순환-B] 상반된 예규가 있었다는 사정은 있으나 그때 견해표명이 아니라는 일반 법리가 판결문에 없어 판단 하나가 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "과세관청은 이와 다른 예규" -/
  f1 : w.reliedActs = [.guidance]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "공적인 견해를 표명하였다고 볼 수 없을" -/
  a1 : ¬ w.expressesView .guidance

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reliedActs := [.guidance] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 91누9893-2 — hold-out(사후 검증)

법원의 결론: 원칙 위반이 아니다
[s15] 원문: "국세행정의 관행이라고도 할 수 없을 것이다"

**미증명** (other): [순환-B] 일반적으로 받아들여졌는지가 다툼이고 그 판단 하나가 결론이다. s16은 합병등기일 당시 견해가 변경되었음을 원고들이 자인한다고 적어 시정 쪽 사실이 있으나, 합병계약(s15) 때에도 시정된 뒤였는지는 없어 ¬correctedBefore의 부정으로 세우지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "1985. 1. 10.에는 종전의 위 1981. 9. 26.자 예규마저 변경하였으므로" -/
  f1 : w.practiceGrounds = [.other]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "일반적으로 납세의무자에게 받아들여진 세법해석 또는 국세행정의 관행이라고도 할 수 없을" -/
  a1 : ¬ w.acceptedBy .other

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    practiceGrounds := [.other] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.GoodFaith.Cases.C91Nu9893
