import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 2009-12-24 선고 2007두5004 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-12-24_2007두5004.md` (sha256 `fe2500257011eb1e…`).
문장 대장: `docs/nts15/ledger/2007두5004.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C2007Du5004

namespace I1

/-!
## 쟁점 2007두5004-1 — 보정용

법원의 결론: 원칙 위반이 아니다
[s54] 원문: "원심의 위와 같은 판단은 정당하다"

**미증명** (other): [순환-B] 신뢰에 따른 행위인지가 다툼이고 그 판단이 곧 결론이다. 원고의 행위를 정하는 사실 구절이 없다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s53] 원문: "납세자가 과세관청의 견해표명을 신뢰하고 그에 따라 무엇인가 행위를 한 것이라고 보기 어렵다" -/
  a1 : ¬ w.actMotive = some .reliance

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C2007Du5004
