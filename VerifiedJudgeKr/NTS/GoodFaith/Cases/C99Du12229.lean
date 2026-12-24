import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 2001-06-29 선고 99두12229 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-06-29_99두12229.md` (sha256 `b333bacafa28e558…`).
문장 대장: `docs/nts15/ledger/99두12229.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C99Du12229

namespace I1

/-!
## 쟁점 99두12229-1 — 보정용

법원의 결론: 원칙 위반이다
[s9] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (other): [순환] 견해표명·귀책사유가 다툼이고 규칙은 판단을 묶기만 한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "부가가치세법기본통칙이나 국세청의 질의회신" -/
  f2 : w.reliedActs = [.guidance]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (4개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "연체료도 부가가치세 과세표준에 포함된다는 공적인 견해를 표명하였고" -/
  a1 : w.expressesView .guidance
  /-- [s8] 원문: "원고에게 어떠한 귀책사유도 없어 보이며" -/
  a2 : w.noFault
  /-- [s8] 원문: "원고로서는 부가가치세를 환급받기는 커녕 오히려 부가가치세를 납부하여야 하는 불이익을 받게 되므로" -/
  a3 : w.contraryDisposition
  /-- [s8] 원문: "원고는 피고의 견해표명을 신뢰하고 소외 회사에게 부가가치세액을 가산하여 연체료를 지급하였고" -/
  a4 : w.actMotive = some .reliance

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actMotive := some .reliance
    reliedActs := [.guidance]
    expressesView := fun _ => True
    noFault := True
    contraryDisposition := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C99Du12229
