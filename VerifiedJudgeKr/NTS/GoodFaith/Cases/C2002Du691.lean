import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 2003-08-22 선고 2002두691 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-08-22_2002두691.md` (sha256 `d25f36711ab6c864…`).
문장 대장: `docs/nts15/ledger/2002두691.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C2002Du691

namespace I1

/-!
## 쟁점 2002두691-1 — 보정용

법원의 결론: 원칙 위반이 아니다
[s12] 원문: "같은 취지의 원심 판단은 정당하고"

**미증명** (other): [순환-B] 상속세 과세 때의 평가가 양도차익 산정에 관한 견해표명인지가 다툼이고 그 판단 하나가 결론이다. s11은 일반 문장 꼴이지만 이 사건 결론이라 법리로 삼지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "상속 당시 과세관청이 이 사건 주식의 시가를 산정하기 어렵다고 하여" -/
  f1 : w.reliedActs = [.other]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "공적 견해를 표명한 것으로 볼 수는 없다" -/
  a1 : ¬ w.expressesView .other

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reliedActs := [.other] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C2002Du691
