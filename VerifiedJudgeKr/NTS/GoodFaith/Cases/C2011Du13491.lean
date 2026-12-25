import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 2012-01-12 선고 2011두13491 (관세경정처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-01-12_2011두13491.md` (sha256 `97d5a44842482047…`).
문장 대장: `docs/nts15/ledger/2011두13491.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C2011Du13491

namespace I1

/-!
## 쟁점 2011두13491-1 — 보정용

법원의 결론: 원칙 위반이 아니다
[s15] 원문: "신뢰보호의 원칙에 위배되지 않는다"

**미증명** (other): [순환-B] 수입신고 수리가 견해표명인지가 다툼이고 그 판단 하나가 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "수입신고 수리행위" -/
  f1 : w.reliedActs = [.other]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "수입신고 수리행위가 이 사건 각 처분에 관하여 신뢰의 대상이 되는 공적인 견해표명이라고 할 수 없고" -/
  a1 : ¬ w.expressesView .other

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reliedActs := [.other] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C2011Du13491
