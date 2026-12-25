import VerifiedJudgeKr.NTS.Penalty.Rules

/-!
# 대법원 2008-12-11 선고 2006두17840 (농어촌특별세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-12-11_2006두17840.md` (sha256 `138a175f6487278f…`).
문장 대장: `docs/nts48/ledger/2006두17840.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Penalty.Cases.C2006Du17840

namespace I2

/-!
## 쟁점 2006두17840-2 — 보정용

법원의 결론: 가산세를 부과할 수 없다
[s18] 원문: "원심의 위와 같은 판단은 정당"

**미증명** (rule_gap): 다툼: 청산소득 과세 여부에 관한 해석 곤란과 부과 경위에 비추어 정당한 사유가 있는가. 판결문에서 결론을 가르는 것은 정당한 사유에 관한 이 사건 판단 자체뿐이고, 그보다 낮은 사실·판단에서 결론을 끌어내는 일반 법리가 없다. 그 판단을 전제로 받으면 순환이다. 견해 대립을 전제로 받아도 "그로 인해 의무해태를 탓할 수 없다"는 판단이 더 필요하고, 그것이 결론이다. 견해 대립만으로 정당한 사유가 된다는 법리는 없다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "제1심과 항소심 법원도 견해가 나뉘었던 점" -/
  a1 : w.viewConflict

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    viewConflict := True }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Penalty.Cases.C2006Du17840
