import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 2002-02-08 선고 2000두1652 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-02-08_2000두1652.md` (sha256 `0583879360dc58ea…`).
문장 대장: `docs/nts15/ledger/2000두1652.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C2000Du1652

namespace I1

/-!
## 쟁점 2000두1652-1 — 보정용

법원의 결론: 원칙 위반이 아니다
[s17] 원문: "원고의 주장을 배척한 원심의 조치는 정당하고"

**미증명** (no_facts): 종교단체의 부동산 처분을 과세하지 않아 온 사실과 과세하지 않겠다는 의사표시 사정의 인정이 없다. "인정할 아무런 증거가 없다"(s17)를 반대 사실로 바꾸지 않는다.
-/

end I1

namespace I2

/-!
## 쟁점 2000두1652-2 — 보정용

법원의 결론: 원칙 위반이 아니다
[s21] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (other): [순환-B] 통칙이 신도회에도 미치는 견해표명인지가 다툼이고 그 판단 하나가 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "국세기본법기본통칙(1-4-02…13, 1995. 8. 14. 삭제)" -/
  f1 : w.reliedActs = [.guidance]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s20] 원문: "공적 견해를 표명한 것으로는 볼 수 없고" -/
  a1 : ¬ w.expressesView .guidance

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reliedActs := [.guidance] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.GoodFaith.Cases.C2000Du1652
