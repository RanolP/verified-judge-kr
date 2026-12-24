import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2004-07-08 선고 2004다18736 (손해배상(지))

원문: precedent-kr `민사/대법원/대법원_2004-07-08_2004다18736.md` (sha256 `257d61d7174236a3…`).
문장 대장: `docs/copyright/ledger/2004다18736.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2004Da18736

namespace I1

/-!
## 쟁점 2004다18736-1 — 보정용

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s10] 원문: "실질적 유사성이 있다고 하기는 어려우므로"

**미증명** (rule_gap): 다툼은 실질적 유사성이다. 유사한 전주 부분이 구전가요의 변형에 불과하다는 것까지는 도출되나, 남은 공통점(디스코 풍의 비슷한 템포)만으로는 유사하지 않다는 일반 법리가 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "구전가요에서 따온 리듬, 가락, 화성에" -/
  f1 : w.partsInEarlierWorks

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "다소의 변형을 가한 것에 불과한" -/
  a1 : w.restCommonplace

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Unprotected w := by
  exact .priorAndCommonplace hf.f1 ha.a1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    partsInEarlierWorks := True
    restCommonplace := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Copyright.Ledger.Cases.C2004Da18736
