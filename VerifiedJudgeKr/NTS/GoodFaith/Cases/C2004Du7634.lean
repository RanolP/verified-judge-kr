import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 2005-08-19 선고 2004두7634 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-08-19_2004두7634.md` (sha256 `da0df0412d4eef60…`).
문장 대장: `docs/nts15/ledger/2004두7634.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C2004Du7634

namespace I1

/-!
## 쟁점 2004두7634-1 — 보정용

법원의 결론: 원칙 위반이 아니다
[s44] 원문: "원심의 판단은 정당하고"

**미증명** (other): [순환-B] 고지서 교부가 견해표명인지가 다툼이고 그 판단 하나가 결론이다. 교부 사실은 "원고가 주장하는 바와 같은"(s43)이라 인정사실로 보기도 어렵다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s43] 원문: "담당공무원으로부터 통상의 세율을 적용한 등록세 고지서를 교부받은" -/
  f1 : w.reliedActs = [.other]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s43] 원문: "공적인 견해표명을 한 것으로 볼 수 없어" -/
  a1 : ¬ w.expressesView .other

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reliedActs := [.other] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C2004Du7634
