import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 2002-10-25 선고 2001두1253 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-10-25_2001두1253.md` (sha256 `c32005de66f9534a…`).
문장 대장: `docs/nts15/ledger/2001두1253.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C2001Du1253

namespace I1

/-!
## 쟁점 2001두1253-1 — 보정용

법원의 결론: 원칙 위반이 아니다
[s16] 원문: "이러한 원심의 판단은 정당하고"

**미증명** (other): [순환-B] 해설 책자와 기고문이 공적 견해표명인지가 다툼이고 그 판단이 곧 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "책자에서" -/
  f1 : w.reliedActs = [.announcement, .other]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "그러한 점만으로는 과세관청이 과세하지 아니한다는 공적 견해나 의사를 표시하였다거나" -/
  a1 : ¬ w.expressesView .announcement
  /-- [s15] 원문: "그러한 점만으로는 과세관청이 과세하지 아니한다는 공적 견해나 의사를 표시하였다거나" -/
  a2 : ¬ w.expressesView .other

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reliedActs := [.announcement, .other] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2001두1253-2 — 보정용

법원의 결론: 원칙 위반이 아니다
[s16] 원문: "이러한 원심의 판단은 정당하고"

**미증명** (other): [순환-B] 일반적으로 받아들여졌는지가 다툼이고 그 판단 하나가 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "책자에서" -/
  f1 : w.practiceGrounds = [.other]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "세법의 해석 등이 납세자에게 일반적으로 받아들여져 신뢰를 형성하였다고 인정하기에 부족하다" -/
  a1 : ¬ w.acceptedBy .other

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    practiceGrounds := [.other] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.GoodFaith.Cases.C2001Du1253
