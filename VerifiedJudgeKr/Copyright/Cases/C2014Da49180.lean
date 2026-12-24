import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2017-11-09 선고 2014다49180 (손해배상)

원문: precedent-kr `민사/대법원/대법원_2017-11-09_2014다49180.md` (sha256 `4be0795ab7a36c1f…`).
문장 대장: `docs/copyright/ledger/2014다49180.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2014Da49180

namespace I1

/-!
## 쟁점 2014다49180-1 — 검증용(사후 검증)

법원의 결론: 저작물 인정(그 밖의 요건은 판단 안 함)
[s30] 원문: "기존의 방송 프로그램과는 구별되는 창작적 개성을 가지고 있다고 할 수 있다"

**미증명** (rule_gap): 리얼리티 프로그램의 창작성이 다툼이다. 구성요소([s21]~[s28])는 사실이나 선택·배열에서 창작성을 끌어내는 규칙은 [s17]의 "구별되는 창작적 개성" 판단 그 자체를 요건으로 해 결론과 같다.
-/

end I1

namespace I2

/-!
## 쟁점 2014다49180-2 — 검증용(사후 검증)

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s39] 원문: "실질적 유사성을 부정한 원심의 결론은 수긍할 수 있고"
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s29] 원문: "아이디어의 영역에 속하거나 다른 프로그램에서도 이미 사용되는" -/
  a1 : w.sharedPartsCommonplace
  /-- [s37] 원문: "프로그램의 성격, 등장인물, 구체적인 사건의 진행과 내용 및 그 구성 등에서 표현상의 상당한 차이" -/
  a2 : w.distinctivePartsDiffer

theorem holding (w : World) (ha : Assessments w) : NotInfringes w := by
  exact .notSimilar (.onlyCommonShared ha.a1 ha.a2)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    sharedPartsCommonplace := True
    distinctivePartsDiffer := True }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2014다49180-3 — 검증용(사후 검증)

법원의 결론: 결론 없음
[s47] 원문: "필요한 심리를 다하지 아니하여"

**미증명** (court_undetermined): 선택·배열의 창작성과 유사성을 다시 심리하라고 파기환송하였다("유사성이 인정된다고 볼 여지").
-/

end I3

end VJK.Copyright.Ledger.Cases.C2014Da49180
