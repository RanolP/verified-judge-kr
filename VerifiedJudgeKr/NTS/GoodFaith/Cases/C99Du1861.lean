import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 2002-03-29 선고 99두1861 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-03-29_99두1861.md` (sha256 `37a886a985a56394…`).
문장 대장: `docs/nts15/ledger/99두1861.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C99Du1861

namespace I1

/-!
## 쟁점 99두1861-1 — 보정용

법원의 결론: 원칙 위반이 아니다
[s16] 원문: "신의성실의 원칙에 관한 법리오해, 판단유탈이나"

**미증명** (other): [순환-B] 처분이 협의(견해표명)에 반하는지가 다툼이고 그 판단 하나가 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "과세협의" -/
  f1 : w.reliedActs = [.announcement]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "이 사건 과세협의의 내용에 반한다고 볼 수 없어" -/
  a1 : ¬ w.contraryDisposition

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reliedActs := [.announcement] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C99Du1861
