import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 2001-04-24 선고 2000두5203 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-04-24_2000두5203.md` (sha256 `670db52d0640de47…`).
문장 대장: `docs/nts15/ledger/2000두5203.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C2000Du5203

namespace I1

/-!
## 쟁점 2000두5203-1 — 보정용

법원의 결론: 원칙 위반이 아니다
[s12] 원문: "원고의 주장을 모두 배척한 조치는 정당하고"

**미증명** (other): [순환-B] 예규가 일반론적 견해표명인지가 다툼이고 그 판단 하나가 결론이다(일반론적 견해표명에는 원칙을 적용하지 않는다는 법리 s11은 규칙에서 expressesView 판단으로 받는다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "국세청의 1990. 7. 20. 자 예규" -/
  f1 : w.reliedActs = [.guidance]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "일반적인 견해를 표명한 것에 불과하고" -/
  a1 : ¬ w.expressesView .guidance

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reliedActs := [.guidance] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2000두5203-2 — 보정용

법원의 결론: 원칙 위반이 아니다
[s12] 원문: "원고의 주장을 모두 배척한 조치는 정당하고"

**미증명** (other): [순환] "1997. 5. 20. 자 예규로 해석을 달리하게 된 것이 아니다"(s12)라는 판단 하나가 곧 결론이고, 해석 변경이 있었는지를 정할 사실 구절이 없다.
-/

end I2

namespace I3

/-!
## 쟁점 2000두5203-3 — 보정용

법원의 결론: 원칙 위반이 아니다
[s12] 원문: "원고의 주장을 모두 배척한 조치는 정당하고"

**미증명** (other): [순환] 관행의 근거로 내세운 사정의 인정 구절이 없고 "관행이 일반적으로 성립하였다고 볼 수 없다"(s12)는 판단 하나가 결론이다.
-/

end I3

end VJK.NTS.GoodFaith.Cases.C2000Du5203
