import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 2002-11-26 선고 2001두9103 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-11-26_2001두9103.md` (sha256 `ac411675ae8f4a9b…`).
문장 대장: `docs/nts15/ledger/2001두9103.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C2001Du9103

namespace I1

/-!
## 쟁점 2001두9103-1 — 보정용

법원의 결론: 원칙 위반이 아니다
[s10] 원문: "신의성실의 원칙에 관한 법리를 오해한 위법이 있고"

**미증명** (other): [순환-B] 시행 시기에 관한 견해표명인지와 귀책사유가 다툼이고 판단 하나가 결론이다. 보도자료 발표일과 양도일의 선후를 정할 양도일 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "'시행규칙을 개정하여 법제처의 심의를 거쳐 6월 말경 공포·시행할 예정'이라고 밝힌" -/
  f1 : w.reliedActs = [.announcement]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원고에게 과세관청의 견해표명을 신뢰한 데 귀책사유가 없다고 볼 수 없고" -/
  a1 : ¬ w.noFault

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reliedActs := [.announcement] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C2001Du9103
