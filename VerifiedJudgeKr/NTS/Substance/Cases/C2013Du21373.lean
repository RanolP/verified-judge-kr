import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2015-07-23 선고 2013두21373 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-07-23_2013두21373.md` (sha256 `0a03751e55c25d4e…`).
문장 대장: `docs/nts14/ledger/2013두21373.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2013Du21373

namespace I1

/-!
## 쟁점 2013두21373-1 — 검증용(사후 검증)

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s14] 원문: "원심의 이러한 판단은 정당하고"

**미증명** (rule_gap): 실질 귀속자 판단이 다툼이다. 인정사실(자금·업무·시설)에서 "지배·관리 능력 없음"과 "실질 지배"를 끌어내는 일반 법리가 없고, 형식상 당사자·실질 주체라는 판단은 결론 자체다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "1999. 12.경" -/
  f1 : w.date = some 19991201
  /-- [s12] 원문: "우선주 122,541,211주(총 발행주식의 50%)를 1주당 5,000원에 취득하였고" -/
  f2 : .holder ∈ w.titled

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "이러한 형식과 실질의 괴리는 오직 한·네 조세조약을 적용받아 조세를 회피할 목적에서 비롯된 것으로 볼 수 있다" -/
  a1 : w.avoidanceGap

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    titled := [.holder],
    date := some 19991201,
    avoidanceGap := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2013두21373-2 — 검증용(사후 검증)

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s19] 원문: "이러한 원심의 판단은 정당하고"

**미증명** (rule_gap): 양수인을 내세운 데 조세회피 목적이 없어 직접 양도로 볼 수 있는지가 다툼이다. 법리는 일반으로 적혀 있으나 그 전제가 양도인 명목성(쟁점 1의 판단 묶음)과 목적 판단이라, 받으면 목표가 판단의 묶음이 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "2006. 2. 9. 원고에게" -/
  f1 : w.date = some 20060209

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    date := some 20060209 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Substance.Cases.C2013Du21373
