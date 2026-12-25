import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2010-10-28 선고 2009도4949 (정보통신망이용촉진및정보보호등에관한법률위반(명예훼손)·명예훼손·업무방해)

원문: precedent-kr `형사/대법원/대법원_2010-10-28_2009도4949.md` (sha256 `aabb2c98aa6badfa…`).
문장 대장: `docs/defamation/ledger/2009도4949.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2009Do4949

namespace I1

/-!
## 쟁점 2009도4949-1 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s13] 원문: "위와 같은 사정들에 비추어 보면, 원심 판시와 같은 사유만으로 이 사건 각 범행일시에 피고인에게 위와 같이 적시된 사실이 허위라는 인식이 있었다고 보기 어렵다."

**미증명** (rule_gap): [판단만으로 닫힘] 다툼인 '허위의 인식' 판단 하나로 닫힌다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "적시된 사실이 허위라는 인식이 있었다고 보기 어렵다" -/
  a1 : ¬ w.knewFalse

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    knewFalse := False }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2009도4949-2 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s13] 원문: "위와 같은 사정들에 비추어 보면, 원심 판시와 같은 사유만으로 이 사건 각 범행일시에 피고인에게 위와 같이 적시된 사실이 허위라는 인식이 있었다고 보기 어렵다."

**미증명** (rule_gap): [판단만으로 닫힘] 다툼인 '허위의 인식' 판단 하나로 닫힌다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "적시된 사실이 허위라는 인식이 있었다고 보기 어렵다" -/
  a1 : ¬ w.knewFalse

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    knewFalse := False }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.DefamationLedger.Cases.C2009Do4949
