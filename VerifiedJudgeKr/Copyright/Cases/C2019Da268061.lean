import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2021-06-30 선고 2019다268061 (저작권침해등)

원문: precedent-kr `민사/대법원/대법원_2021-06-30_2019다268061.md` (sha256 `f7cd5ca1325ab8f8…`).
원심: 서울고등법원 2019-08-29 선고 2019나2007790, precedent-kr `민사/하급심/서울고등법원_2019-08-29_2019나2007790.md` (sha256 `17d31507e5d0b3ca…`).
제1심: 서울중앙지방법원 2019-01-09 선고 2013가합77879, precedent-kr `민사/하급심/서울중앙지방법원_2019-01-09_2013가합77879.md` (sha256 `e6ab3794ae774c59…`).
문장 대장: `docs/copyright/ledger/2019다268061.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2019Da268061

namespace I1

/-!
## 쟁점 2019다268061-1 — 검증용(사후 검증)

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s18] 원문: "원심이 같은 취지에서 원고 저작물의 교감ㆍ표점 부분이 창작성을 가지지 않는다고 판단한 것은 옳다"

**미증명** (rule_gap): '누가 하더라도 같거나 비슷할 수밖에 없는 표현은 창작물이 아니다'는 법리는 s10에 일반 법리로 적혀 있으나 규칙에 없다. 이 사건 적용인 s16은 그 정의 문구 자체(논리구성상 달리 표현하기 어려워 같거나 비슷하게 표현될 수밖에 없다)이고 s15·s17도 창작성의 결론이어서 전제로 받지 않았다. 규칙을 더해도 전제로 받을 그 아래 단계의 사실이 없다.
-/

end I1

namespace I2

/-!
## 쟁점 2019다268061-2 — 검증용(사후 검증)

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s23] 원문: "저작물의 실질적 유사성과 저작권 침해에 관한 법리를 오해하고 필요한 심리를 다하지 않아 판결에 영향을 미친 잘못이 없다"
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [원심 서울고등법원 2019-08-29 선고 2019나2007790 · a76] 원문: "일부 단어가 소외인본과 동일한 표현이 나오는 부분이 있지만 이는 원문을 직역한데 따른 불가피한 측면으로 보여 역자만이 가진 독창적인 표현이라고 볼 수 없고"
  상급심이 수긍함: [s23] "저작물의 실질적 유사성과 저작권 침해에 관한 법리를 오해하고 필요한 심리를 다하지 않아 판결에 영향을 미친 잘못이 없다" -/
  a1 : w.sharedPartsCommonplace
  /-- [원심 서울고등법원 2019-08-29 선고 2019나2007790 · a94] 원문: "표현이 다른 부분은 번역자의 창조적 특성이 들어난 부분으로 볼 수 있어"
  상급심이 수긍함: [s23] "저작물의 실질적 유사성과 저작권 침해에 관한 법리를 오해하고 필요한 심리를 다하지 않아 판결에 영향을 미친 잘못이 없다" -/
  a2 : w.distinctivePartsDiffer

theorem holding (w : World) (ha : Assessments w) : NotInfringes w .reproduction ∧ NotInfringes w .distribution := by
  exact ⟨.notSimilar (.onlyCommonShared ha.a1 ha.a2), .notSimilar (.onlyCommonShared ha.a1 ha.a2)⟩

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

end VJK.Copyright.Ledger.Cases.C2019Da268061
